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
f_puts:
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
        b L10
        li 3, 45
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, 16(31)
        neg 3, 3
        std 3, 16(31)
L10:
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
        b L12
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
L12:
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
L14:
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
        b L16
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
L16:
        cmpdi 3, 0
        bne . + 8
        b L15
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
        b L14
L15:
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
L17:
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
        b L18
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L17
L18:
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
L19:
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
        b L21
        li 3, 32
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
L20:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L19
L21:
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
        b L22
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L22:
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
L24:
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
        b L26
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
        b L27
        ld 3, -16(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L27:
L25:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L24
L26:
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
        b L29
        ld 3, 24(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_1@h
        ori 3, 3, s_1@l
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
L29:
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
        lis 3, s_2@h
        ori 3, 3, s_2@l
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
        lis 3, s_3@h
        ori 3, 3, s_3@l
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
        lis 3, s_4@h
        ori 3, 3, s_4@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 2
        std 3, -8(31)
        li 3, 100
        std 3, -32(31)
L31:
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
        b L33
        li 3, 2
        std 3, -16(31)
        li 3, 1
        std 3, -24(31)
L34:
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
        b L35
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
        b L36
        li 3, 0
        std 3, -24(31)
        b L35
L36:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L34
L35:
        ld 3, -24(31)
        cmpdi 3, 0
        bne . + 8
        b L38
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
L38:
L32:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L31
L33:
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
        lis 3, s_5@h
        ori 3, 3, s_5@l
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
L40:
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
        b L42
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
L41:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L40
L42:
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
L43:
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
        b L45
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
L44:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L43
L45:
        lis 3, s_6@h
        ori 3, 3, s_6@l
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
        b L46
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L46:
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
        lis 3, s_7@h
        ori 3, 3, s_7@l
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
        lis 3, s_8@h
        ori 3, 3, s_8@l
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
        b L48
        lis 3, s_9@h
        ori 3, 3, s_9@l
        std 3, 16(31)
L48:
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
        b L50
        li 3, 31
        std 3, -8(31)
L50:
        li 3, 0
        std 3, -16(31)
        ld 3, -8(31)
        std 3, -40(31)
L52:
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
        b L54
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
L53:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L52
L54:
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
L55:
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
        b L57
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
L58:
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
        b L60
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
        b L61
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
L61:
L59:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L58
L60:
L56:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L55
L57:
        lis 3, s_10@h
        ori 3, 3, s_10@l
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
        lis 3, s_11@h
        ori 3, 3, s_11@l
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
        lis 3, s_12@h
        ori 3, 3, s_12@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 64
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_13@h
        ori 3, 3, s_13@l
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
        lis 3, s_14@h
        ori 3, 3, s_14@l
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
        lis 3, s_15@h
        ori 3, 3, s_15@l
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
        lis 3, s_16@h
        ori 3, 3, s_16@l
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
        lis 3, s_17@h
        ori 3, 3, s_17@l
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
        lis 3, s_18@h
        ori 3, 3, s_18@l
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
        lis 3, s_19@h
        ori 3, 3, s_19@l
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
        lis 3, s_3@h
        ori 3, 3, s_3@l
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
f_free_place:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_USED@h
        ori 9, 9, g_USED@l
        ld 3, 0(9)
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
        lis 3, 0x4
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
        b L63
        lis 3, s_20@h
        ori 3, 3, s_20@l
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
L63:
        lis 3, s_21@h
        ori 3, 3, s_21@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        bl f_free_place
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, 0x4
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_free_place
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_23@h
        ori 3, 3, s_23@l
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
L65:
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
        b L66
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
        b L67
        b L65
L67:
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
        b L71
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
L71:
        cmpdi 3, 0
        bne . + 8
        b L69
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 48
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L70
L69:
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
        b L74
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
L74:
        cmpdi 3, 0
        bne . + 8
        b L72
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 87
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L73
L72:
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
        b L77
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
L77:
        cmpdi 3, 0
        bne . + 8
        b L75
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 55
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L76
L75:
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
        b L78
        li 3, -1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L78:
L76:
L73:
L70:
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
        b L80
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
L80:
        b L65
L66:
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
        addi 1, 1, -56
        lis 3, 0x4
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
        b L82
        bl f_room
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L82:
        bl f_free_place
        std 3, -8(31)
        li 3, 72
        std 3, -16(31)
        lis 3, s_24@h
        ori 3, 3, s_24@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        std 3, -24(31)
L84:
        ld 3, -24(31)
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
        b L85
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
        b L86
        lis 3, s_25@h
        ori 3, 3, s_25@l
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
L86:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L84
L85:
        ld 3, -8(31)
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
        std 3, -32(31)
        ld 3, -8(31)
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
        std 3, -40(31)
        ld 3, -8(31)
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
        b L88
        ld 3, -8(31)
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
        b L88
        ld 3, -8(31)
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
        b L88
        ld 3, -8(31)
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
        cmpdi 3, 0
        bne . + 8
        b L88
        ld 3, -8(31)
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
L88:
        std 3, -48(31)
        ld 3, -48(31)
        cmpdi 3, 0
        bne . + 8
        b L89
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
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L89
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L89
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L89
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, 0x4
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L89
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
L89:
        std 3, -48(31)
L90:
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
        b L92
        b L91
L92:
        ld 3, -48(31)
        cmpdi 3, 0
        bne . + 8
        b L96
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L96:
        cmpdi 3, 0
        bne . + 8
        b L94
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L94:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L90
L91:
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
        b L99
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L99:
        cmpdi 3, 0
        bne . + 8
        b L97
        lis 3, s_26@h
        ori 3, 3, s_26@l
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
L97:
L100:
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
        b L101
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L100
L101:
        ld 3, -8(31)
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
        ld 3, -8(31)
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
        ld 3, -8(31)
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
        ld 3, -8(31)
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
        ld 3, -8(31)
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
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        lis 9, g_USED@h
        ori 9, 9, g_USED@l
        std 3, 0(9)
        lis 3, s_27@h
        ori 3, 3, s_27@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -8(31)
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
        lis 3, s_28@h
        ori 3, 3, s_28@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_29@h
        ori 3, 3, s_29@l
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
L102:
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
        b L104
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
        lis 3, s_30@h
        ori 3, 3, s_30@l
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
L103:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L102
L104:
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
        lis 3, s_31@h
        ori 3, 3, s_31@l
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
L105:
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
        b L107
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
        b L110
        ld 3, -16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_32@h
        ori 3, 3, s_32@l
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
L110:
        cmpdi 3, 0
        bne . + 8
        b L108
        lis 3, s_30@h
        ori 3, 3, s_30@l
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
        lis 3, s_33@h
        ori 3, 3, s_33@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_run
        addi 1, 1, 16
L108:
L106:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L105
L107:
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
L111:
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
        b L113
        b L111
L113:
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
        b L115
        b L112
L115:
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
        b L119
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
L119:
        cmpdi 3, 0
        bne . + 8
        b L117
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
        b L120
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
L120:
        b L111
L117:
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
        b L124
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
L124:
        cmpdi 3, 0
        bne . + 8
        b L122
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
L122:
        b L111
L112:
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
L125:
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
        b L127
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
L127:
        cmpdi 3, 0
        bne . + 8
        b L126
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L125
L126:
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
        b L128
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
L130:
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
        b L131
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L130
L131:
L128:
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
        b L132
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L132:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_34@h
        ori 3, 3, s_34@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L134
        lis 3, s_35@h
        ori 3, 3, s_35@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_36@h
        ori 3, 3, s_36@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_37@h
        ori 3, 3, s_37@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_38@h
        ori 3, 3, s_38@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_39@h
        ori 3, 3, s_39@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_40@h
        ori 3, 3, s_40@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_41@h
        ori 3, 3, s_41@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_42@h
        ori 3, 3, s_42@l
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
L134:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_43@h
        ori 3, 3, s_43@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L136
        bl f_listing
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L136:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_44@h
        ori 3, 3, s_44@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L138
        bl f_selftest
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L138:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_45@h
        ori 3, 3, s_45@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L140
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L140:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_46@h
        ori 3, 3, s_46@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L142
        bl f_room
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L142:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_47@h
        ori 3, 3, s_47@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L144
        bl f_load
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L144:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_48@h
        ori 3, 3, s_48@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        beq . + 8
        b L148
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_49@h
        ori 3, 3, s_49@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
L148:
        cmpdi 3, 0
        bne . + 8
        b L146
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
        b L149
        lis 3, s_50@h
        ori 3, 3, s_50@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L150
L149:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_49@h
        ori 3, 3, s_49@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L151
        lis 3, s_51@h
        ori 3, 3, s_51@l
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
        lis 3, s_52@h
        ori 3, 3, s_52@l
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
        lis 3, s_53@h
        ori 3, 3, s_53@l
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
        b L152
L151:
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
        b L153
        lis 3, s_54@h
        ori 3, 3, s_54@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L154
L153:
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
L154:
L152:
L150:
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L146:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        std 3, -16(31)
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_55@h
        ori 3, 3, s_55@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L155
        ld 3, -8(31)
        std 3, -16(31)
L157:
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
        b L159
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
L159:
        cmpdi 3, 0
        bne . + 8
        b L158
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L157
L158:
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
        b L160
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
L160:
L155:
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
        b L162
        lis 3, s_56@h
        ori 3, 3, s_56@l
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
L162:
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
        lis 3, s_57@h
        ori 3, 3, s_57@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_58@h
        ori 3, 3, s_58@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_59@h
        ori 3, 3, s_59@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_60@h
        ori 3, 3, s_60@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_61@h
        ori 3, 3, s_61@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_58@h
        ori 3, 3, s_58@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_62@h
        ori 3, 3, s_62@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_63@h
        ori 3, 3, s_63@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_64@h
        ori 3, 3, s_64@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_66@h
        ori 3, 3, s_66@l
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
        lis 3, s_67@h
        ori 3, 3, s_67@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_68@h
        ori 3, 3, s_68@l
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
        lis 3, s_69@h
        ori 3, 3, s_69@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_70@h
        ori 3, 3, s_70@l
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
        lis 3, s_71@h
        ori 3, 3, s_71@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_72@h
        ori 3, 3, s_72@l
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
        lis 3, s_73@h
        ori 3, 3, s_73@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_74@h
        ori 3, 3, s_74@l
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
        lis 3, s_75@h
        ori 3, 3, s_75@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_76@h
        ori 3, 3, s_76@l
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
        lis 3, s_77@h
        ori 3, 3, s_77@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_78@h
        ori 3, 3, s_78@l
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
        lis 3, s_32@h
        ori 3, 3, s_32@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_79@h
        ori 3, 3, s_79@l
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
        lis 3, s_80@h
        ori 3, 3, s_80@l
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
        lis 3, s_81@h
        ori 3, 3, s_81@l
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
        lis 3, s_82@h
        ori 3, 3, s_82@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        bl f_selftest
L164:
        lis 3, s_83@h
        ori 3, 3, s_83@l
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
        b L166
        b L165
L166:
        b L164
L165:
        lis 3, s_84@h
        ori 3, 3, s_84@l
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
b_KEYBUF: .skip 16
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_KEYS: .skip 8
g_KEY_AT: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
