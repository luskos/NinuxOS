# Seed.asmo for MicroBlaze
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        imm boot_stack_top@h
        addik r1, r0, boot_stack_top@l
        imm f___start@h
        brlid r15, f___start
        nop
halted:
        imm halted@h
        bri halted
f___start:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r3, r0, 2
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        swi r3, r5, 0
        imm f_main@h
        brlid r15, f_main
        nop
        imm halted@h
        bri halted
f___putc:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
L1:
        imm 0x8400
        addik r3, r0, 8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L2@h
        beqi r3, L2
        imm L1@h
        bri L1
L2:
        imm 0x8400
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f___getc:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        imm 0x8400
        addik r3, r0, 8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L3@h
        beqi r3, L3
        addik r3, r0, -1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L3:
        imm 0x8400
        addik r3, r0, 0
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 255
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_puts:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
L5:
        lwi r3, r19, 8
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L6@h
        beqi r3, L6
        lwi r3, r19, 8
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, 8
        imm L5@h
        bri L5
L6:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_putn:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L7@h
        beqi r3, L7
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
L7:
        addik r3, r0, 48
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r5, r3, r4
        mul r5, r5, r3
        rsubk r3, r5, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_nl:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r3, r0, 13
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_head:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r3, r0, 32
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_seal:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23374
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_write:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23374
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23886
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 24
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_fill:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        addik r3, r0, 0
        swi r3, r19, -4
        lwi r3, r19, 12
        swi r3, r19, -8
L9:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L11@h
        beqi r3, L11
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L10:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L9@h
        bri L9
L11:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_start:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 15
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        swi r3, r5, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        swi r3, r5, 0
        addik r3, r0, 0
        imm g_TM_FAULTS@h
        addik r5, r0, g_TM_FAULTS@l
        swi r3, r5, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 256
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L12@h
        beqi r3, L12
        addik r3, r0, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        swi r3, r5, 0
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L12:
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 229
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_fill@h
        brlid r15, f_tm_fill
        nop
        addik r1, r1, 12
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_write@h
        brlid r15, f_tm_write
        nop
        addik r1, r1, 20
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_inside:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_holds:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_sound:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -4
        lwi r3, r19, 8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23374
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L16@h
        bnei r3, L16
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L16:
        imm L14@h
        beqi r3, L14
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L14:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L19@h
        bnei r3, L19
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L19:
        imm L17@h
        beqi r3, L17
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L17:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L20@h
        beqi r3, L20
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23886
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L20:
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_next:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_sound@h
        brlid r15, f_tm_sound
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L23@h
        beqi r3, L23
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L23:
        imm L21@h
        beqi r3, L21
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L21:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, 8
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L24@h
        beqi r3, L24
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L24:
        lwi r3, r19, 8
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_find:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L26@h
        beqi r3, L26
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L26:
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -4
L28:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L29@h
        beqi r3, L29
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L32@h
        beqi r3, L32
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L32:
        imm L30@h
        beqi r3, L30
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L30:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        imm L28@h
        bri L28
L29:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_free:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        addik r3, r0, 0
        swi r3, r19, -4
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -8
L33:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L35@h
        beqi r3, L35
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L35:
        imm L34@h
        beqi r3, L34
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L36@h
        beqi r3, L36
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
L36:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        imm L33@h
        bri L33
L34:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_largest:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        addik r3, r0, 0
        swi r3, r19, -4
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -8
L38:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L40@h
        beqi r3, L40
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L40:
        imm L39@h
        beqi r3, L39
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L43@h
        beqi r3, L43
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L44@h
        bnei r3, L44
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L44:
L43:
        imm L41@h
        beqi r3, L41
        lwi r3, r19, -8
        swi r3, r19, -4
L41:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        imm L38@h
        bri L38
L39:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_may:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        imm f_tm_free@h
        brlid r15, f_tm_free
        nop
        swi r3, r19, -4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L45@h
        beqi r3, L45
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L45:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4096
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L47@h
        beqi r3, L47
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L47:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_give:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -32
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L51@h
        bnei r3, L51
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L51@h
        bnei r3, L51
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L51@h
        bnei r3, L51
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_may@h
        brlid r15, f_tm_may
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L51:
        imm L49@h
        beqi r3, L49
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L49:
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 15
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        swi r3, r19, -4
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -8
L52:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L53@h
        beqi r3, L53
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L56@h
        beqi r3, L56
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L56@h
        beqi r3, L56
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L57@h
        bnei r3, L57
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L57:
L56:
        imm L54@h
        beqi r3, L54
        imm L53@h
        bri L53
L54:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        imm L52@h
        bri L52
L53:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L58@h
        beqi r3, L58
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L58:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -12
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L60@h
        beqi r3, L60
        lwi r3, r19, -12
        swi r3, r19, -4
L60:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        swi r3, r19, -16
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -20
        addik r3, r0, 0
        swi r3, r19, -24
        addik r3, r0, 0
        swi r3, r19, -28
        lwi r3, r19, -20
        swi r3, r19, -32
L62:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L64@h
        beqi r3, L64
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 229
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L65@h
        beqi r3, L65
        addik r3, r0, 1
        swi r3, r19, -24
L65:
L63:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -28
        imm L62@h
        bri L62
L64:
        lwi r3, r19, -24
        imm L67@h
        beqi r3, L67
        imm g_TM_FAULTS@h
        addik r5, r0, g_TM_FAULTS@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        imm g_TM_FAULTS@h
        addik r5, r0, g_TM_FAULTS@l
        swi r3, r5, 0
        imm s_1@h
        addik r3, r0, s_1@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
L67:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L69@h
        beqi r3, L69
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_write@h
        brlid r15, f_tm_write
        nop
        addik r1, r1, 20
L69:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_write@h
        brlid r15, f_tm_write
        nop
        addik r1, r1, 20
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_head@h
        brlid r15, f_tm_head
        nop
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_fill@h
        brlid r15, f_tm_fill
        nop
        addik r1, r1, 12
        lwi r3, r19, -16
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_take:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -20
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L73@h
        bnei r3, L73
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L73@h
        bnei r3, L73
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L73:
        imm L71@h
        beqi r3, L71
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L71:
        lwi r3, r19, -4
        swi r3, r19, -8
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L76@h
        beqi r3, L76
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L76@h
        beqi r3, L76
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_sound@h
        brlid r15, f_tm_sound
        nop
        addik r1, r1, 4
L76:
        imm L74@h
        beqi r3, L74
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
L74:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L79@h
        beqi r3, L79
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23886
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L79:
        imm L77@h
        beqi r3, L77
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -20
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L82@h
        beqi r3, L82
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_sound@h
        brlid r15, f_tm_sound
        nop
        addik r1, r1, 4
        imm L82@h
        beqi r3, L82
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L82:
        imm L80@h
        beqi r3, L80
        lwi r3, r19, -20
        swi r3, r19, -8
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
L80:
L77:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 229
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_fill@h
        brlid r15, f_tm_fill
        nop
        addik r1, r1, 12
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_write@h
        brlid r15, f_tm_write
        nop
        addik r1, r1, 20
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_hand:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L85@h
        bnei r3, L85
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L85@h
        bnei r3, L85
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L85@h
        bnei r3, L85
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L85:
        imm L83@h
        beqi r3, L83
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L83:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_lock:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L88@h
        bnei r3, L88
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L88@h
        bnei r3, L88
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L88:
        imm L86@h
        beqi r3, L86
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L86:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_whose:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L89@h
        beqi r3, L89
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L89:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_off:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        addik r3, r0, 0
        swi r3, r19, -4
        addik r3, r0, 1
        swi r3, r19, -8
L91:
        lwi r3, r19, -8
        imm L93@h
        beqi r3, L93
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L93:
        imm L92@h
        beqi r3, L92
        addik r3, r0, 0
        swi r3, r19, -8
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -12
L94:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L95@h
        beqi r3, L95
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L98@h
        beqi r3, L98
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L99@h
        bnei r3, L99
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L99:
L98:
        imm L96@h
        beqi r3, L96
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_take@h
        brlid r15, f_tm_take
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        addik r3, r0, 1
        swi r3, r19, -8
        imm L95@h
        bri L95
L96:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -12
        imm L94@h
        bri L94
L95:
        imm L91@h
        bri L91
L92:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_leave:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L100@h
        beqi r3, L100
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L100:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_off@h
        brlid r15, f_tm_off
        nop
        addik r1, r1, 8
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_end_call:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L102@h
        beqi r3, L102
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L102:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_off@h
        brlid r15, f_tm_off
        nop
        addik r1, r1, 8
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_list:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L104@h
        beqi r3, L104
        imm s_2@h
        addik r3, r0, s_2@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L104:
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -4
L106:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L107@h
        beqi r3, L107
        imm s_3@h
        addik r3, r0, s_3@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        imm s_4@h
        addik r3, r0, s_4@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        imm s_5@h
        addik r3, r0, s_5@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L108@h
        beqi r3, L108
        imm s_6@h
        addik r3, r0, s_6@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm L109@h
        bri L109
L108:
        imm s_7@h
        addik r3, r0, s_7@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L110@h
        beqi r3, L110
        imm s_8@h
        addik r3, r0, s_8@l
        imm L111@h
        bri L111
L110:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L112@h
        beqi r3, L112
        imm s_9@h
        addik r3, r0, s_9@l
        imm L113@h
        bri L113
L112:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L114@h
        beqi r3, L114
        imm s_10@h
        addik r3, r0, s_10@l
        imm L115@h
        bri L115
L114:
        imm s_11@h
        addik r3, r0, s_11@l
L115:
L113:
L111:
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L116@h
        beqi r3, L116
        imm s_12@h
        addik r3, r0, s_12@l
        imm L117@h
        bri L117
L116:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L118@h
        beqi r3, L118
        imm s_13@h
        addik r3, r0, s_13@l
        imm L119@h
        bri L119
L118:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L120@h
        beqi r3, L120
        imm s_14@h
        addik r3, r0, s_14@l
        imm L121@h
        bri L121
L120:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L122@h
        beqi r3, L122
        imm s_15@h
        addik r3, r0, s_15@l
        imm L123@h
        bri L123
L122:
        imm s_16@h
        addik r3, r0, s_16@l
L123:
L121:
L119:
L117:
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
L109:
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        imm L106@h
        bri L106
L107:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_tm_check:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -32
        addik r3, r0, 0
        swi r3, r19, -4
        addik r3, r0, 0
        swi r3, r19, -8
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        swi r3, r19, -12
L124:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L126@h
        beqi r3, L126
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L126:
        imm L125@h
        beqi r3, L125
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -16
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_sound@h
        brlid r15, f_tm_sound
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L127@h
        beqi r3, L127
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm s_17@h
        addik r3, r0, s_17@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23374
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L131@h
        bnei r3, L131
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_seal@h
        brlid r15, f_tm_seal
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L131:
        imm L129@h
        beqi r3, L129
        imm s_18@h
        addik r3, r0, s_18@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L129:
        imm s_19@h
        addik r3, r0, s_19@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        imm s_20@h
        addik r3, r0, s_20@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
        imm L128@h
        bri L128
L127:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L132@h
        beqi r3, L132
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        swi r3, r19, -20
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        swi r3, r19, -24
        addik r3, r0, 0
        swi r3, r19, -28
        lwi r3, r19, -24
        swi r3, r19, -32
L134:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L136@h
        beqi r3, L136
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 229
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L137@h
        beqi r3, L137
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm s_21@h
        addik r3, r0, s_21@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_FROM@h
        addik r5, r0, g_TM_FROM@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
        imm L136@h
        bri L136
L137:
L135:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -28
        imm L134@h
        bri L134
L136:
L132:
L128:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_next@h
        brlid r15, f_tm_next
        nop
        addik r1, r1, 4
        swi r3, r19, -12
        imm L124@h
        bri L124
L125:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L139@h
        beqi r3, L139
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm s_23@h
        addik r3, r0, s_23@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
L139:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_at:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_new:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L141@h
        beqi r3, L141
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L141:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 31574
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_set:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, 20
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_put:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_get:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_row:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L145@h
        bnei r3, L145
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L145:
        imm L143@h
        beqi r3, L143
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L143:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L148@h
        bnei r3, L148
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L148:
        imm L146@h
        beqi r3, L146
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L146:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r3, r3, r4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_check:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -40
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L151@h
        bnei r3, L151
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L151@h
        bnei r3, L151
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L151@h
        bnei r3, L151
        lwi r3, r19, 8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 31574
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L151:
        imm L149@h
        beqi r3, L149
        addik r3, r0, -1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L149:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -12
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L154@h
        bnei r3, L154
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L154:
        imm L152@h
        beqi r3, L152
        addik r3, r0, -1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L152:
        addik r3, r0, 0
        swi r3, r19, -16
        lwi r3, r19, -12
        swi r3, r19, -40
L155:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -40
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L157@h
        beqi r3, L157
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -20
        lwi r3, r19, -20
        lwi r3, r3, 0
        swi r3, r19, -24
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -28
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -32
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L160@h
        bnei r3, L160
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 15
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L160:
        imm L158@h
        beqi r3, L158
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L158:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L161@h
        beqi r3, L161
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L165@h
        bnei r3, L165
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L165@h
        bnei r3, L165
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L165@h
        bnei r3, L165
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L165:
        imm L163@h
        beqi r3, L163
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L163:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L168@h
        beqi r3, L168
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L169@h
        bnei r3, L169
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L169:
L168:
        imm L166@h
        beqi r3, L166
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L166:
L161:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 11
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L170@h
        beqi r3, L170
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_row@h
        brlid r15, f_vt_row
        nop
        addik r1, r1, 12
        swi r3, r19, -36
        lwi r3, r19, -36
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L174@h
        bnei r3, L174
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_row@h
        brlid r15, f_vt_row
        nop
        addik r1, r1, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L174:
        imm L172@h
        beqi r3, L172
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L172:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 14
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L177@h
        beqi r3, L177
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_row@h
        brlid r15, f_vt_row
        nop
        addik r1, r1, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L177:
        imm L175@h
        beqi r3, L175
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L175:
L170:
L156:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        imm L155@h
        bri L155
L157:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_work:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -40
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -4
        lwi r3, r19, -4
        lwi r3, r3, 0
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L178@h
        beqi r3, L178
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L178:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L180@h
        beqi r3, L180
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L180:
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        swi r3, r19, -12
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        swi r3, r19, -16
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 11
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L182@h
        beqi r3, L182
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -24
        addik r3, r0, 0
        swi r3, r19, -28
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_row@h
        brlid r15, f_vt_row
        nop
        addik r1, r1, 12
        swi r3, r19, -40
L184:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -40
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L186@h
        beqi r3, L186
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -32
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 14
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L187@h
        beqi r3, L187
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, -1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        swi r3, r19, -32
        imm L188@h
        bri L188
L187:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -36
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 11
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L189@h
        beqi r3, L189
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        swi r3, r19, -32
        imm L190@h
        bri L190
L189:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L191@h
        beqi r3, L191
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        or r3, r4, r3
        swi r3, r19, -32
        imm L192@h
        bri L192
L191:
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        swi r3, r19, -32
L192:
L190:
L188:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L185:
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -28
        imm L184@h
        bri L184
L186:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L182:
        addik r3, r0, 0
        swi r3, r19, -20
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L193@h
        beqi r3, L193
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        and r3, r4, r3
        swi r3, r19, -20
        imm L194@h
        bri L194
L193:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L195@h
        beqi r3, L195
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        or r3, r4, r3
        swi r3, r19, -20
        imm L196@h
        bri L196
L195:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L197@h
        beqi r3, L197
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        swi r3, r19, -20
        imm L198@h
        bri L198
L197:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L199@h
        beqi r3, L199
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, -1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        swi r3, r19, -20
        imm L200@h
        bri L200
L199:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L201@h
        beqi r3, L201
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -20
        imm L202@h
        bri L202
L201:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 7
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L203@h
        beqi r3, L203
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -20
        imm L204@h
        bri L204
L203:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L205@h
        beqi r3, L205
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L207@h
        beqi r3, L207
        addik r3, r0, 1
        swi r3, r19, -20
L207:
        imm L206@h
        bri L206
L205:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -20
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L209@h
        beqi r3, L209
        lwi r3, r19, -16
        swi r3, r19, -20
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_run:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -36
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_check@h
        brlid r15, f_vt_check
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L211@h
        beqi r3, L211
        imm g_VT_REFUSED@h
        addik r5, r0, g_VT_REFUSED@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        imm g_VT_REFUSED@h
        addik r5, r0, g_VT_REFUSED@l
        swi r3, r5, 0
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L211:
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -8
        addik r3, r0, 0
        swi r3, r19, -12
        lwi r3, r19, 8
        swi r3, r19, -24
L213:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L215@h
        beqi r3, L215
        addik r3, r0, 0
        swi r3, r19, -16
        lwi r3, r19, -8
        swi r3, r19, -28
L216:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L218@h
        beqi r3, L218
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_work@h
        brlid r15, f_vt_work
        nop
        addik r1, r1, 12
L217:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        imm L216@h
        bri L216
L218:
        addik r3, r0, 0
        swi r3, r19, -16
        lwi r3, r19, -8
        swi r3, r19, -32
L219:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L221@h
        beqi r3, L221
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -20
        lwi r3, r19, -20
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L222@h
        beqi r3, L222
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L222:
L220:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        imm L219@h
        bri L219
L221:
        addik r3, r0, 0
        swi r3, r19, -16
        lwi r3, r19, -8
        swi r3, r19, -36
L224:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L226@h
        beqi r3, L226
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -20
        lwi r3, r19, -20
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L227@h
        beqi r3, L227
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L227:
L225:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        imm L224@h
        bri L224
L226:
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L214:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L213@h
        bri L213
L215:
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_name:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L229@h
        beqi r3, L229
        imm s_24@h
        addik r3, r0, s_24@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L229:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L231@h
        beqi r3, L231
        imm s_25@h
        addik r3, r0, s_25@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L231:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L233@h
        beqi r3, L233
        imm s_26@h
        addik r3, r0, s_26@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L233:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L235@h
        beqi r3, L235
        imm s_27@h
        addik r3, r0, s_27@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L235:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L237@h
        beqi r3, L237
        imm s_28@h
        addik r3, r0, s_28@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L237:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L239@h
        beqi r3, L239
        imm s_29@h
        addik r3, r0, s_29@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L239:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L241@h
        beqi r3, L241
        imm s_30@h
        addik r3, r0, s_30@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L241:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 7
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L243@h
        beqi r3, L243
        imm s_31@h
        addik r3, r0, s_31@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L243:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L245@h
        beqi r3, L245
        imm s_32@h
        addik r3, r0, s_32@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L245:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 9
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L247@h
        beqi r3, L247
        imm s_33@h
        addik r3, r0, s_33@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L247:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L249@h
        beqi r3, L249
        imm s_34@h
        addik r3, r0, s_34@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L249:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 11
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L251@h
        beqi r3, L251
        imm s_35@h
        addik r3, r0, s_35@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L251:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L253@h
        beqi r3, L253
        imm s_36@h
        addik r3, r0, s_36@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L253:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 13
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L255@h
        beqi r3, L255
        imm s_37@h
        addik r3, r0, s_37@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L255:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 14
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L257@h
        beqi r3, L257
        imm s_38@h
        addik r3, r0, s_38@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L257:
        imm s_39@h
        addik r3, r0, s_39@l
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_vt_list:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -20
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -4
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        swi r3, r19, -20
L259:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L261@h
        beqi r3, L261
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_at@h
        brlid r15, f_vt_at
        nop
        addik r1, r1, 8
        swi r3, r19, -12
        lwi r3, r19, -12
        lwi r3, r3, 0
        swi r3, r19, -16
        imm s_40@h
        addik r3, r0, s_40@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        imm s_4@h
        addik r3, r0, s_4@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_name@h
        brlid r15, f_vt_name
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L262@h
        beqi r3, L262
        imm s_41@h
        addik r3, r0, s_41@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L266@h
        beqi r3, L266
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L266@h
        beqi r3, L266
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 14
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L266:
        imm L264@h
        beqi r3, L264
        imm s_42@h
        addik r3, r0, s_42@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
L264:
L262:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 11
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L267@h
        beqi r3, L267
        imm s_43@h
        addik r3, r0, s_43@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_puts@h
        brlid r15, f_tm_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_putn@h
        brlid r15, f_tm_putn
        nop
        addik r1, r1, 4
L267:
        imm f_tm_nl@h
        brlid r15, f_tm_nl
        nop
L260:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L259@h
        bri L259
L261:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_puts:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
L269:
        lwi r3, r19, 8
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L270@h
        beqi r3, L270
        lwi r3, r19, 8
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, 8
        imm L269@h
        bri L269
L270:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_nl:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r3, r0, 13
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_say:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm f_nl@h
        brlid r15, f_nl
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_putn:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L271@h
        beqi r3, L271
        addik r3, r0, 45
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        lwi r3, r19, 8
        rsubk r3, r3, r0
        swi r3, r19, 8
L271:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L273@h
        beqi r3, L273
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
L273:
        addik r3, r0, 48
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r5, r3, r4
        mul r5, r5, r3
        rsubk r3, r5, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_same:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
L275:
        lwi r3, r19, 12
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L277@h
        beqi r3, L277
        lwi r3, r19, 12
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L277:
        imm L276@h
        beqi r3, L276
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, 12
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, 8
        imm L275@h
        bri L275
L276:
        lwi r3, r19, 12
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_length:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        addik r3, r0, 0
        swi r3, r19, -4
L278:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L279@h
        beqi r3, L279
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L278@h
        bri L278
L279:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_pad:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_length@h
        brlid r15, f_length
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, 8
        swi r3, r19, -8
L280:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L282@h
        beqi r3, L282
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
L281:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L280@h
        bri L280
L282:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_put:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L283@h
        beqi r3, L283
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L283:
        imm b_CAB@h
        addik r3, r0, b_CAB@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 24
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        swi r3, r5, 0
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_find:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        addik r3, r0, 0
        swi r3, r19, -4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        swi r3, r19, -12
L285:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L287@h
        beqi r3, L287
        imm b_CAB@h
        addik r3, r0, b_CAB@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        lwi r3, r19, -8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L288@h
        beqi r3, L288
        lwi r3, r19, -8
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L288:
L286:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L285@h
        bri L285
L287:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_run:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -4
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L290@h
        beqi r3, L290
        lwi r3, r19, 12
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_44@h
        addik r3, r0, s_44@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L290:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        brald r15, r3
        nop
        addik r1, r1, 4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_hello:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        imm s_45@h
        addik r3, r0, s_45@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_0@h
        addik r3, r0, s_0@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_primes:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -16
        imm s_46@h
        addik r3, r0, s_46@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 2
        swi r3, r19, -4
        addik r3, r0, 100
        swi r3, r19, -16
L292:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L294@h
        beqi r3, L294
        addik r3, r0, 2
        swi r3, r19, -8
        addik r3, r0, 1
        swi r3, r19, -12
L295:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L296@h
        beqi r3, L296
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r5, r3, r4
        mul r5, r5, r3
        rsubk r3, r5, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L297@h
        beqi r3, L297
        addik r3, r0, 0
        swi r3, r19, -12
        imm L296@h
        bri L296
L297:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L295@h
        bri L295
L296:
        lwi r3, r19, -12
        imm L299@h
        beqi r3, L299
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
L299:
L293:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L292@h
        bri L292
L294:
        imm f_nl@h
        brlid r15, f_nl
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_fib:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -20
        imm s_47@h
        addik r3, r0, s_47@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        swi r3, r19, -4
        addik r3, r0, 1
        swi r3, r19, -8
        addik r3, r0, 0
        swi r3, r19, -12
        addik r3, r0, 23
        swi r3, r19, -20
L301:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L303@h
        beqi r3, L303
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        lwi r3, r19, -8
        swi r3, r19, -4
        lwi r3, r19, -16
        swi r3, r19, -8
L302:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L301@h
        bri L301
L303:
        imm f_nl@h
        brlid r15, f_nl
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_total:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        addik r3, r0, 0
        swi r3, r19, -4
        addik r3, r0, 1
        swi r3, r19, -8
        addik r3, r0, 101
        swi r3, r19, -12
L304:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L306@h
        beqi r3, L306
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
L305:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L304@h
        bri L304
L306:
        imm s_48@h
        addik r3, r0, s_48@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm f_nl@h
        brlid r15, f_nl
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_move:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L307@h
        beqi r3, L307
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L307:
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_move@h
        brlid r15, f_move
        nop
        addik r1, r1, 16
        imm g_MOVES@h
        addik r5, r0, g_MOVES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        imm g_MOVES@h
        addik r5, r0, g_MOVES@l
        swi r3, r5, 0
        lwi r3, r19, 20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_move@h
        brlid r15, f_move
        nop
        addik r1, r1, 16
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_hanoi:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r3, r0, 0
        imm g_MOVES@h
        addik r5, r0, g_MOVES@l
        swi r3, r5, 0
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_move@h
        brlid r15, f_move
        nop
        addik r1, r1, 16
        imm s_49@h
        addik r3, r0, s_49@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm g_MOVES@h
        addik r5, r0, g_MOVES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_50@h
        addik r3, r0, s_50@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_sort:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -28
        lwi r3, r19, 8
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L309@h
        beqi r3, L309
        imm s_51@h
        addik r3, r0, s_51@l
        swi r3, r19, 8
L309:
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_length@h
        brlid r15, f_length
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 31
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L311@h
        beqi r3, L311
        addik r3, r0, 31
        swi r3, r19, -4
L311:
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        swi r3, r19, -20
L313:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L315@h
        beqi r3, L315
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L314:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L313@h
        bri L313
L315:
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        swi r3, r19, -24
L316:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L318@h
        beqi r3, L318
        addik r3, r0, 0
        swi r3, r19, -12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -28
L319:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L321@h
        beqi r3, L321
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L322@h
        beqi r3, L322
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        swi r3, r19, -16
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L322:
L320:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L319@h
        bri L319
L321:
L317:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L316@h
        bri L316
L318:
        imm s_52@h
        addik r3, r0, s_52@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm b_WORK@h
        addik r3, r0, b_WORK@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_53@h
        addik r3, r0, s_53@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_bits:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -16
        addik r3, r0, 7
        swi r3, r19, -4
        addik r3, r0, -6
        swi r3, r19, -8
        addik r3, r0, 12
        swi r3, r19, -12
        addik r3, r0, 30000
        swi r3, r19, -16
        imm s_54@h
        addik r3, r0, s_54@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_55@h
        addik r3, r0, s_55@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_56@h
        addik r3, r0, s_56@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        bsll r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_57@h
        addik r3, r0, s_57@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 9
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        bsra r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_58@h
        addik r3, r0, s_58@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_59@h
        addik r3, r0, s_59@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        idiv r5, r3, r4
        mul r5, r5, r3
        rsubk r3, r5, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_60@h
        addik r3, r0, s_60@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_61@h
        addik r3, r0, s_61@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        xori r3, r3, -1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_echo:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_room:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L324@h
        beqi r3, L324
        imm s_62@h
        addik r3, r0, s_62@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L324:
        imm f_tm_largest@h
        brlid r15, f_tm_largest
        nop
        swi r3, r19, -4
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L326@h
        beqi r3, L326
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_holds@h
        brlid r15, f_tm_holds
        nop
        addik r1, r1, 4
        swi r3, r19, -8
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_may@h
        brlid r15, f_tm_may
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L328@h
        beqi r3, L328
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_may@h
        brlid r15, f_tm_may
        nop
        addik r1, r1, 4
        swi r3, r19, -8
L328:
L326:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 64
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L330@h
        beqi r3, L330
        imm s_63@h
        addik r3, r0, s_63@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L330:
        imm s_64@h
        addik r3, r0, s_64@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_66@h
        addik r3, r0, s_66@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_hexin:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -16
        addik r3, r0, 0
        swi r3, r19, -4
        addik r3, r0, 0
        swi r3, r19, -8
L332:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L333@h
        beqi r3, L333
        imm f___getc@h
        brlid r15, f___getc
        nop
        swi r3, r19, -12
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L334@h
        beqi r3, L334
        imm L332@h
        bri L332
L334:
        addik r3, r0, -1
        swi r3, r19, -16
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 48
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L338@h
        beqi r3, L338
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 57
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L338:
        imm L336@h
        beqi r3, L336
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 48
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L337@h
        bri L337
L336:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 97
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L341@h
        beqi r3, L341
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 102
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L341:
        imm L339@h
        beqi r3, L339
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 87
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L340@h
        bri L340
L339:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 65
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L344@h
        beqi r3, L344
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 70
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
L344:
        imm L342@h
        beqi r3, L342
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 55
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L343@h
        bri L343
L342:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 46
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L345@h
        beqi r3, L345
        addik r3, r0, -1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L345:
L343:
L340:
L337:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L347@h
        beqi r3, L347
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
L347:
        imm L332@h
        bri L332
L333:
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_load:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -36
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L349@h
        beqi r3, L349
        imm f_room@h
        brlid r15, f_room
        nop
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L349:
        addik r3, r0, 40
        swi r3, r19, -4
        imm s_67@h
        addik r3, r0, s_67@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        swi r3, r19, -8
L351:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L352@h
        beqi r3, L352
        imm f_hexin@h
        brlid r15, f_hexin
        nop
        swi r3, r19, -28
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L353@h
        beqi r3, L353
        imm s_68@h
        addik r3, r0, s_68@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L353:
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L351@h
        bri L351
L352:
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -12
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        swi r3, r19, -16
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 79
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L355@h
        beqi r3, L355
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 77
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L355@h
        beqi r3, L355
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 83
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L355@h
        beqi r3, L355
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 65
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L355:
        swi r3, r19, -20
        lwi r3, r19, -20
        imm L356@h
        beqi r3, L356
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L356@h
        beqi r3, L356
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L356@h
        beqi r3, L356
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L356@h
        beqi r3, L356
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L356:
        swi r3, r19, -20
        addik r3, r0, 0
        swi r3, r19, -24
        lwi r3, r19, -20
        imm L357@h
        beqi r3, L357
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -24
L357:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L359@h
        beqi r3, L359
        addik r3, r0, 0
        swi r3, r19, -32
        lwi r3, r19, -4
        swi r3, r19, -36
L361:
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L363@h
        beqi r3, L363
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_HEADBUF@h
        addik r3, r0, b_HEADBUF@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -32
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lbui r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L362:
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -32
        imm L361@h
        bri L361
L363:
L359:
L364:
        imm f_hexin@h
        brlid r15, f_hexin
        nop
        swi r3, r19, -28
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L366@h
        beqi r3, L366
        imm L365@h
        bri L365
L366:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L370@h
        beqi r3, L370
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L370:
        imm L368@h
        beqi r3, L368
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L368:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L364@h
        bri L364
L365:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L373@h
        bnei r3, L373
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L373:
        imm L371@h
        beqi r3, L371
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L374@h
        beqi r3, L374
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_take@h
        brlid r15, f_tm_take
        nop
        addik r1, r1, 4
L374:
        imm s_69@h
        addik r3, r0, s_69@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L371:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_lock@h
        brlid r15, f_tm_lock
        nop
        addik r1, r1, 4
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 24
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 28
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        imm g_OWNER@h
        addik r5, r0, g_OWNER@l
        swi r3, r5, 0
        imm s_70@h
        addik r3, r0, s_70@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_71@h
        addik r3, r0, s_71@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_72@h
        addik r3, r0, s_72@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_drop:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -20
        lwi r3, r19, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_find@h
        brlid r15, f_find
        nop
        addik r1, r1, 4
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L376@h
        beqi r3, L376
        imm s_73@h
        addik r3, r0, s_73@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L376:
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L378@h
        beqi r3, L378
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        swi r3, r19, -8
L378:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L380@h
        beqi r3, L380
        imm s_74@h
        addik r3, r0, s_74@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L380:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_leave@h
        brlid r15, f_tm_leave
        nop
        addik r1, r1, 4
        imm b_CAB@h
        addik r3, r0, b_CAB@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
L382:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L383@h
        beqi r3, L383
        addik r3, r0, 0
        swi r3, r19, -16
        addik r3, r0, 5
        swi r3, r19, -20
L384:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L386@h
        beqi r3, L386
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L385:
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -16
        imm L384@h
        bri L384
L386:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L382@h
        bri L382
L383:
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        swi r3, r5, 0
        imm s_75@h
        addik r3, r0, s_75@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_trial:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -24
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L387@h
        beqi r3, L387
        imm s_76@h
        addik r3, r0, s_76@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L387:
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 100
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1000
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -8
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 64
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -12
        imm s_77@h
        addik r3, r0, s_77@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm f_tm_list@h
        brlid r15, f_tm_list
        nop
        imm s_78@h
        addik r3, r0, s_78@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_79@h
        addik r3, r0, s_79@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 9
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_hand@h
        brlid r15, f_tm_hand
        nop
        addik r1, r1, 8
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_whose@h
        brlid r15, f_tm_whose
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_80@h
        addik r3, r0, s_80@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_81@h
        addik r3, r0, s_81@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_free@h
        brlid r15, f_tm_free
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L389@h
        beqi r3, L389
        imm s_82@h
        addik r3, r0, s_82@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L390@h
        bri L390
L389:
        imm s_83@h
        addik r3, r0, s_83@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
L390:
        imm s_84@h
        addik r3, r0, s_84@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_end_call@h
        brlid r15, f_tm_end_call
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_85@h
        addik r3, r0, s_85@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_86@h
        addik r3, r0, s_86@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_find@h
        brlid r15, f_tm_find
        nop
        addik r1, r1, 4
        swi r3, r19, -16
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -20
        imm f_tm_largest@h
        brlid r15, f_tm_largest
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_inside@h
        brlid r15, f_tm_inside
        nop
        addik r1, r1, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 40
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -24
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        imm f_tm_check@h
        brlid r15, f_tm_check
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_87@h
        addik r3, r0, s_87@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 23886
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 229
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_leave@h
        brlid r15, f_tm_leave
        nop
        addik r1, r1, 4
        addik r3, r0, 9
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_leave@h
        brlid r15, f_tm_leave
        nop
        addik r1, r1, 4
        imm s_88@h
        addik r3, r0, s_88@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm f_tm_check@h
        brlid r15, f_tm_check
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_89@h
        addik r3, r0, s_89@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm f_tm_list@h
        brlid r15, f_tm_list
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_circuits:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -44
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L391@h
        beqi r3, L391
        imm s_90@h
        addik r3, r0, s_90@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L391:
        imm s_91@h
        addik r3, r0, s_91@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_new@h
        brlid r15, f_vt_new
        nop
        addik r1, r1, 8
        swi r3, r19, -4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_list@h
        brlid r15, f_vt_list
        nop
        addik r1, r1, 4
        imm s_92@h
        addik r3, r0, s_92@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_93@h
        addik r3, r0, s_93@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        imm s_94@h
        addik r3, r0, s_94@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_95@h
        addik r3, r0, s_95@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_new@h
        brlid r15, f_vt_new
        nop
        addik r1, r1, 8
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        imm s_96@h
        addik r3, r0, s_96@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_get@h
        brlid r15, f_vt_get
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -12
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -16
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -20
        addik r3, r0, 0
        swi r3, r19, -24
        addik r3, r0, 8
        swi r3, r19, -40
L393:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -40
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L395@h
        beqi r3, L395
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 255
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        swi r3, r4, 0
L394:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -24
        imm L393@h
        bri L393
L395:
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_new@h
        brlid r15, f_vt_new
        nop
        addik r1, r1, 8
        swi r3, r19, -28
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 13
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        addik r3, r0, 0
        swi r3, r19, -32
        addik r3, r0, 0
        swi r3, r19, -24
        addik r3, r0, 8
        swi r3, r19, -44
L396:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -44
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L398@h
        beqi r3, L398
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L399@h
        beqi r3, L399
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -32
L399:
L397:
        lwi r3, r19, -24
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -24
        imm L396@h
        bri L396
L398:
        imm s_97@h
        addik r3, r0, s_97@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_98@h
        addik r3, r0, s_98@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -20
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_99@h
        addik r3, r0, s_99@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 28
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_22@h
        addik r3, r0, s_22@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_100@h
        addik r3, r0, s_100@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 9
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        imm s_101@h
        addik r3, r0, s_101@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L401@h
        beqi r3, L401
        imm s_102@h
        addik r3, r0, s_102@l
        imm L402@h
        bri L402
L401:
        imm s_103@h
        addik r3, r0, s_103@l
L402:
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_set@h
        brlid r15, f_vt_set
        nop
        addik r1, r1, 20
        imm s_104@h
        addik r3, r0, s_104@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L403@h
        beqi r3, L403
        imm s_102@h
        addik r3, r0, s_102@l
        imm L404@h
        bri L404
L403:
        imm s_103@h
        addik r3, r0, s_103@l
L404:
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 2
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_give@h
        brlid r15, f_tm_give
        nop
        addik r1, r1, 20
        swi r3, r19, -36
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -36
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_put@h
        brlid r15, f_vt_put
        nop
        addik r1, r1, 12
        imm s_105@h
        addik r3, r0, s_105@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -28
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_vt_run@h
        brlid r15, f_vt_run
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L405@h
        beqi r3, L405
        imm s_102@h
        addik r3, r0, s_102@l
        imm L406@h
        bri L406
L405:
        imm s_103@h
        addik r3, r0, s_103@l
L406:
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 7
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_leave@h
        brlid r15, f_tm_leave
        nop
        addik r1, r1, 4
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_leave@h
        brlid r15, f_tm_leave
        nop
        addik r1, r1, 4
        imm s_106@h
        addik r3, r0, s_106@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm f_tm_check@h
        brlid r15, f_tm_check
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_107@h
        addik r3, r0, s_107@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_listing:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        addik r3, r0, 0
        swi r3, r19, -4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        swi r3, r19, -12
L407:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L409@h
        beqi r3, L409
        imm b_CAB@h
        addik r3, r0, b_CAB@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm s_40@h
        addik r3, r0, s_40@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 10
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_pad@h
        brlid r15, f_pad
        nop
        addik r1, r1, 8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 6
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_pad@h
        brlid r15, f_pad
        nop
        addik r1, r1, 8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
L408:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L407@h
        bri L407
L409:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_selftest:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        imm s_108@h
        addik r3, r0, s_108@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        swi r3, r19, -4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        swi r3, r19, -12
L410:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L412@h
        beqi r3, L412
        imm b_CAB@h
        addik r3, r0, b_CAB@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 5
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        mul r3, r4, r3
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 16
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L415@h
        beqi r3, L415
        lwi r3, r19, -8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_109@h
        addik r3, r0, s_109@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L415:
        imm L413@h
        beqi r3, L413
        imm s_40@h
        addik r3, r0, s_40@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_pad@h
        brlid r15, f_pad
        nop
        addik r1, r1, 8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_110@h
        addik r3, r0, s_110@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_run@h
        brlid r15, f_run
        nop
        addik r1, r1, 8
L413:
L411:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L410@h
        bri L410
L412:
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_readline:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -8
        addik r3, r0, 0
        swi r3, r19, -4
L416:
        imm f___getc@h
        brlid r15, f___getc
        nop
        swi r3, r19, -8
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L418@h
        beqi r3, L418
        imm L416@h
        bri L416
L418:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 13
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L420@h
        beqi r3, L420
        imm L417@h
        bri L417
L420:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L424@h
        bnei r3, L424
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 127
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
L424:
        imm L422@h
        beqi r3, L422
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L425@h
        beqi r3, L425
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -4
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
        addik r3, r0, 8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
L425:
        imm L416@h
        bri L416
L422:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L429@h
        beqi r3, L429
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 78
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
L429:
        imm L427@h
        beqi r3, L427
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
L427:
        imm L416@h
        bri L416
L417:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        imm f_nl@h
        brlid r15, f_nl
        nop
        lwi r3, r19, -4
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_command:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        addik r1, r1, -12
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        swi r3, r19, -4
L430:
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L432@h
        beqi r3, L432
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L432:
        imm L431@h
        beqi r3, L431
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L430@h
        bri L430
L431:
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L433@h
        beqi r3, L433
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
L435:
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L436@h
        beqi r3, L436
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L435@h
        bri L435
L436:
L433:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L437@h
        beqi r3, L437
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L437:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_111@h
        addik r3, r0, s_111@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L439@h
        beqi r3, L439
        imm s_112@h
        addik r3, r0, s_112@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_113@h
        addik r3, r0, s_113@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_114@h
        addik r3, r0, s_114@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_115@h
        addik r3, r0, s_115@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_116@h
        addik r3, r0, s_116@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_117@h
        addik r3, r0, s_117@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_118@h
        addik r3, r0, s_118@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_119@h
        addik r3, r0, s_119@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_120@h
        addik r3, r0, s_120@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_121@h
        addik r3, r0, s_121@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_122@h
        addik r3, r0, s_122@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_123@h
        addik r3, r0, s_123@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_124@h
        addik r3, r0, s_124@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L439:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_125@h
        addik r3, r0, s_125@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L441@h
        beqi r3, L441
        imm f_listing@h
        brlid r15, f_listing
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L441:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_126@h
        addik r3, r0, s_126@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L443@h
        beqi r3, L443
        imm f_selftest@h
        brlid r15, f_selftest
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L443:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_127@h
        addik r3, r0, s_127@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L445@h
        beqi r3, L445
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L445:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_128@h
        addik r3, r0, s_128@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L447@h
        beqi r3, L447
        imm f_room@h
        brlid r15, f_room
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L447:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_129@h
        addik r3, r0, s_129@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L449@h
        beqi r3, L449
        imm f_load@h
        brlid r15, f_load
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L449:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_130@h
        addik r3, r0, s_130@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L451@h
        beqi r3, L451
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_drop@h
        brlid r15, f_drop
        nop
        addik r1, r1, 4
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L451:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_131@h
        addik r3, r0, s_131@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L453@h
        beqi r3, L453
        imm f_tm_list@h
        brlid r15, f_tm_list
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L453:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_132@h
        addik r3, r0, s_132@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L455@h
        beqi r3, L455
        imm f_tm_check@h
        brlid r15, f_tm_check
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_107@h
        addik r3, r0, s_107@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L455:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_133@h
        addik r3, r0, s_133@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L457@h
        beqi r3, L457
        imm f_trial@h
        brlid r15, f_trial
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L457:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_134@h
        addik r3, r0, s_134@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L459@h
        beqi r3, L459
        imm f_circuits@h
        brlid r15, f_circuits
        nop
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L459:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_135@h
        addik r3, r0, s_135@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L463@h
        bnei r3, L463
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_136@h
        addik r3, r0, s_136@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
L463:
        imm L461@h
        beqi r3, L461
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_find@h
        brlid r15, f_find
        nop
        addik r1, r1, 4
        swi r3, r19, -12
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L464@h
        beqi r3, L464
        imm s_73@h
        addik r3, r0, s_73@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L465@h
        bri L465
L464:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_136@h
        addik r3, r0, s_136@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L466@h
        beqi r3, L466
        imm s_137@h
        addik r3, r0, s_137@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_138@h
        addik r3, r0, s_138@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 4
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_139@h
        addik r3, r0, s_139@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L467@h
        bri L467
L466:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L468@h
        beqi r3, L468
        imm s_140@h
        addik r3, r0, s_140@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L469@h
        bri L469
L468:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
L469:
L467:
L465:
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L461:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        swi r3, r19, -8
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_141@h
        addik r3, r0, s_141@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L470@h
        beqi r3, L470
        lwi r3, r19, -4
        swi r3, r19, -8
L472:
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
        imm L474@h
        beqi r3, L474
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L474:
        imm L473@h
        beqi r3, L473
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L472@h
        bri L472
L473:
        lwi r3, r19, -4
        lbui r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 32
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L475@h
        beqi r3, L475
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
L475:
L470:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_find@h
        brlid r15, f_find
        nop
        addik r1, r1, 4
        swi r3, r19, -12
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L477@h
        beqi r3, L477
        imm s_142@h
        addik r3, r0, s_142@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L477:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_run@h
        brlid r15, f_run
        nop
        addik r1, r1, 8
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
f_main:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        imm s_143@h
        addik r3, r0, s_143@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_144@h
        addik r3, r0, s_144@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_145@h
        addik r3, r0, s_145@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_146@h
        addik r3, r0, s_146@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_147@h
        addik r3, r0, s_147@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_144@h
        addik r3, r0, s_144@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_148@h
        addik r3, r0, s_148@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_149@h
        addik r3, r0, s_149@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_150@h
        addik r3, r0, s_150@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_152@h
        addik r3, r0, s_152@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_hello@h
        addik r3, r0, f_hello@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_153@h
        addik r3, r0, s_153@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_154@h
        addik r3, r0, s_154@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_primes@h
        addik r3, r0, f_primes@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_155@h
        addik r3, r0, s_155@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_156@h
        addik r3, r0, s_156@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_fib@h
        addik r3, r0, f_fib@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_157@h
        addik r3, r0, s_157@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_158@h
        addik r3, r0, s_158@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_total@h
        addik r3, r0, f_total@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_159@h
        addik r3, r0, s_159@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_160@h
        addik r3, r0, s_160@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_hanoi@h
        addik r3, r0, f_hanoi@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_161@h
        addik r3, r0, s_161@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_162@h
        addik r3, r0, s_162@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_sort@h
        addik r3, r0, f_sort@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_163@h
        addik r3, r0, s_163@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_164@h
        addik r3, r0, s_164@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_bits@h
        addik r3, r0, f_bits@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_109@h
        addik r3, r0, s_109@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_151@h
        addik r3, r0, s_151@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_165@h
        addik r3, r0, s_165@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_echo@h
        addik r3, r0, f_echo@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm f_nl@h
        brlid r15, f_nl
        nop
        imm b_SLOTS@h
        addik r3, r0, b_SLOTS@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm 0x4
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_tm_start@h
        brlid r15, f_tm_start
        nop
        addik r1, r1, 8
        imm s_166@h
        addik r3, r0, s_166@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_0@h
        addik r3, r0, s_0@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_167@h
        addik r3, r0, s_167@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm g_COUNT@h
        addik r5, r0, g_COUNT@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_168@h
        addik r3, r0, s_168@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_169@h
        addik r3, r0, s_169@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm g_TM_BYTES@h
        addik r5, r0, g_TM_BYTES@l
        lwi r3, r5, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_170@h
        addik r3, r0, s_170@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm f_selftest@h
        brlid r15, f_selftest
        nop
L479:
        imm s_171@h
        addik r3, r0, s_171@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm f_readline@h
        brlid r15, f_readline
        nop
        imm f_command@h
        brlid r15, f_command
        nop
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L481@h
        beqi r3, L481
        imm L480@h
        bri L480
L481:
        imm L479@h
        bri L479
L480:
        imm s_172@h
        addik r3, r0, s_172@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm halted@h
        bri halted
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
        .balign 8
s_0:
        .ascii "MicroBlaze"; .byte 0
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
