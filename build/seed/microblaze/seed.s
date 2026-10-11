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
f_puts:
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
        imm L7@h
        beqi r3, L7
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
L7:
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
        imm L9@h
        beqi r3, L9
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
L9:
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
L11:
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
        imm L13@h
        beqi r3, L13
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
L13:
        imm L12@h
        beqi r3, L12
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
        imm L11@h
        bri L11
L12:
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
L14:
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
        imm L15@h
        beqi r3, L15
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L14@h
        bri L14
L15:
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
L16:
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
        imm L18@h
        beqi r3, L18
        addik r3, r0, 32
        addik r1, r1, -4
        swi r3, r1, 0
        imm f___putc@h
        brlid r15, f___putc
        nop
        addik r1, r1, 4
L17:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L16@h
        bri L16
L18:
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
        imm L19@h
        beqi r3, L19
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L19:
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
L21:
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
        imm L23@h
        beqi r3, L23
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
        imm L24@h
        beqi r3, L24
        lwi r3, r19, -8
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L24:
L22:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L21@h
        bri L21
L23:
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
        imm L26@h
        beqi r3, L26
        lwi r3, r19, 12
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm s_1@h
        addik r3, r0, s_1@l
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
L26:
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
        imm s_2@h
        addik r3, r0, s_2@l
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
        imm s_3@h
        addik r3, r0, s_3@l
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
        imm s_4@h
        addik r3, r0, s_4@l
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
L28:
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
        imm L30@h
        beqi r3, L30
        addik r3, r0, 2
        swi r3, r19, -8
        addik r3, r0, 1
        swi r3, r19, -12
L31:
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
        imm L32@h
        beqi r3, L32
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
        imm L33@h
        beqi r3, L33
        addik r3, r0, 0
        swi r3, r19, -12
        imm L32@h
        bri L32
L33:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L31@h
        bri L31
L32:
        lwi r3, r19, -12
        imm L35@h
        beqi r3, L35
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
L35:
L29:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L28@h
        bri L28
L30:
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
        imm s_5@h
        addik r3, r0, s_5@l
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
L37:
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
        imm L39@h
        beqi r3, L39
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
L38:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L37@h
        bri L37
L39:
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
L40:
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
        imm L42@h
        beqi r3, L42
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
L41:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L40@h
        bri L40
L42:
        imm s_6@h
        addik r3, r0, s_6@l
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
        imm L43@h
        beqi r3, L43
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L43:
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
        imm s_7@h
        addik r3, r0, s_7@l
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
        imm s_8@h
        addik r3, r0, s_8@l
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
        imm L45@h
        beqi r3, L45
        imm s_9@h
        addik r3, r0, s_9@l
        swi r3, r19, 8
L45:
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
        imm L47@h
        beqi r3, L47
        addik r3, r0, 31
        swi r3, r19, -4
L47:
        addik r3, r0, 0
        swi r3, r19, -8
        lwi r3, r19, -4
        swi r3, r19, -20
L49:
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
        imm L51@h
        beqi r3, L51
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
L50:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L49@h
        bri L49
L51:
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
L52:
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
        imm L54@h
        beqi r3, L54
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
L55:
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
        imm L57@h
        beqi r3, L57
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
        imm L58@h
        beqi r3, L58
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
L58:
L56:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L55@h
        bri L55
L57:
L53:
        lwi r3, r19, -8
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -8
        imm L52@h
        bri L52
L54:
        imm s_10@h
        addik r3, r0, s_10@l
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
        imm s_11@h
        addik r3, r0, s_11@l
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
        imm s_12@h
        addik r3, r0, s_12@l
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
        imm s_13@h
        addik r3, r0, s_13@l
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
        imm s_14@h
        addik r3, r0, s_14@l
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
        imm s_15@h
        addik r3, r0, s_15@l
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
        imm s_16@h
        addik r3, r0, s_16@l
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
        imm s_17@h
        addik r3, r0, s_17@l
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
        imm s_18@h
        addik r3, r0, s_18@l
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
        imm s_19@h
        addik r3, r0, s_19@l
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
        imm s_3@h
        addik r3, r0, s_3@l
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
f_free_place:
        addik r1, r1, -8
        or r5, r15, r0
        swi r5, r1, 4
        swi r19, r1, 0
        or r19, r1, r0
        imm b_SLOTS@h
        addik r3, r0, b_SLOTS@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm g_USED@h
        addik r5, r0, g_USED@l
        lwi r3, r5, 0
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
        imm 0x4
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 256
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L60@h
        beqi r3, L60
        imm s_20@h
        addik r3, r0, s_20@l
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
L60:
        imm s_21@h
        addik r3, r0, s_21@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm f_free_place@h
        brlid r15, f_free_place
        nop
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
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        imm b_SLOTS@h
        addik r3, r0, b_SLOTS@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm 0x4
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_free_place@h
        brlid r15, f_free_place
        nop
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_23@h
        addik r3, r0, s_23@l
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
L62:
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
        imm L63@h
        beqi r3, L63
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
        imm L64@h
        beqi r3, L64
        imm L62@h
        bri L62
L64:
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
        imm L68@h
        beqi r3, L68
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
L68:
        imm L66@h
        beqi r3, L66
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 48
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L67@h
        bri L67
L66:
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
        imm L71@h
        beqi r3, L71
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
L71:
        imm L69@h
        beqi r3, L69
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 87
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L70@h
        bri L70
L69:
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
        imm L74@h
        beqi r3, L74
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
L74:
        imm L72@h
        beqi r3, L72
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 55
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        swi r3, r19, -16
        imm L73@h
        bri L73
L72:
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
        imm L75@h
        beqi r3, L75
        addik r3, r0, -1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L75:
L73:
L70:
L67:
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
        imm L77@h
        beqi r3, L77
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
L77:
        imm L62@h
        bri L62
L63:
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
        addik r1, r1, -28
        imm 0x4
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 256
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L79@h
        beqi r3, L79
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
L79:
        imm f_free_place@h
        brlid r15, f_free_place
        nop
        swi r3, r19, -4
        addik r3, r0, 40
        swi r3, r19, -8
        imm s_24@h
        addik r3, r0, s_24@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        addik r3, r0, 0
        swi r3, r19, -12
L81:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        blti r5, . + 8
        addik r3, r0, 0
        imm L82@h
        beqi r3, L82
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
        imm L83@h
        beqi r3, L83
        imm s_25@h
        addik r3, r0, s_25@l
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
L83:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L81@h
        bri L81
L82:
        lwi r3, r19, -4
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
        swi r3, r19, -16
        lwi r3, r19, -4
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
        swi r3, r19, -20
        lwi r3, r19, -4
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
        imm L85@h
        beqi r3, L85
        lwi r3, r19, -4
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
        imm L85@h
        beqi r3, L85
        lwi r3, r19, -4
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
        imm L85@h
        beqi r3, L85
        lwi r3, r19, -4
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
        imm L85@h
        beqi r3, L85
        lwi r3, r19, -4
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
L85:
        swi r3, r19, -24
        lwi r3, r19, -24
        imm L86@h
        beqi r3, L86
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
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        beqi r5, . + 8
        addik r3, r0, 0
        imm L86@h
        beqi r3, L86
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -8
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L86@h
        beqi r3, L86
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r3, r4
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L86@h
        beqi r3, L86
        lwi r3, r19, -20
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_SLOTS@h
        addik r3, r0, b_SLOTS@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm 0x4
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -4
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        lwi r4, r1, 0
        addik r1, r1, 4
        cmp r5, r4, r3
        addik r3, r0, 1
        bgei r5, . + 8
        addik r3, r0, 0
        imm L86@h
        beqi r3, L86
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
L86:
        swi r3, r19, -24
L87:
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
        imm L89@h
        beqi r3, L89
        imm L88@h
        bri L88
L89:
        lwi r3, r19, -24
        imm L93@h
        beqi r3, L93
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
L93:
        imm L91@h
        beqi r3, L91
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -28
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
L91:
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L87@h
        bri L87
L88:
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
        imm L96@h
        bnei r3, L96
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -16
        lwi r4, r1, 0
        addik r1, r1, 4
        xor r5, r4, r3
        addik r3, r0, 1
        bnei r5, . + 8
        addik r3, r0, 0
L96:
        imm L94@h
        beqi r3, L94
        imm s_26@h
        addik r3, r0, s_26@l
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
L94:
L97:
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
        imm L98@h
        beqi r3, L98
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -12
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        lwi r4, r1, 0
        addik r1, r1, 4
        sbi r3, r4, 0
        lwi r3, r19, -12
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -12
        imm L97@h
        bri L97
L98:
        lwi r3, r19, -4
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
        lwi r3, r19, -4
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
        lwi r3, r19, -4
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
        lwi r3, r19, -4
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
        lwi r3, r19, -4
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
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        lwi r3, r19, -20
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        addik r1, r1, -4
        swi r3, r1, 0
        imm b_SLOTS@h
        addik r3, r0, b_SLOTS@l
        lwi r4, r1, 0
        addik r1, r1, 4
        rsubk r3, r3, r4
        imm g_USED@h
        addik r5, r0, g_USED@l
        swi r3, r5, 0
        imm s_27@h
        addik r3, r0, s_27@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -4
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
        imm s_28@h
        addik r3, r0, s_28@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_puts@h
        brlid r15, f_puts
        nop
        addik r1, r1, 4
        lwi r3, r19, -16
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_putn@h
        brlid r15, f_putn
        nop
        addik r1, r1, 4
        imm s_29@h
        addik r3, r0, s_29@l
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
L99:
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
        imm L101@h
        beqi r3, L101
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
        imm s_30@h
        addik r3, r0, s_30@l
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
L100:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L99@h
        bri L99
L101:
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
        imm s_31@h
        addik r3, r0, s_31@l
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
L102:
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
        imm L104@h
        beqi r3, L104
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
        imm L107@h
        beqi r3, L107
        lwi r3, r19, -8
        lwi r3, r3, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_32@h
        addik r3, r0, s_32@l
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
L107:
        imm L105@h
        beqi r3, L105
        imm s_30@h
        addik r3, r0, s_30@l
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
        imm s_33@h
        addik r3, r0, s_33@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_run@h
        brlid r15, f_run
        nop
        addik r1, r1, 8
L105:
L103:
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L102@h
        bri L102
L104:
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
L108:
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
        imm L110@h
        beqi r3, L110
        imm L108@h
        bri L108
L110:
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
        imm L112@h
        beqi r3, L112
        imm L109@h
        bri L109
L112:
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
        imm L116@h
        bnei r3, L116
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
L116:
        imm L114@h
        beqi r3, L114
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
        imm L117@h
        beqi r3, L117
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
L117:
        imm L108@h
        bri L108
L114:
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
        imm L121@h
        beqi r3, L121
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
L121:
        imm L119@h
        beqi r3, L119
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
L119:
        imm L108@h
        bri L108
L109:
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
L122:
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
        imm L124@h
        beqi r3, L124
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
L124:
        imm L123@h
        beqi r3, L123
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L122@h
        bri L122
L123:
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
        imm L125@h
        beqi r3, L125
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
L127:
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
        imm L128@h
        beqi r3, L128
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L127@h
        bri L127
L128:
L125:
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
        imm L129@h
        beqi r3, L129
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L129:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_34@h
        addik r3, r0, s_34@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L131@h
        beqi r3, L131
        imm s_35@h
        addik r3, r0, s_35@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_36@h
        addik r3, r0, s_36@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_37@h
        addik r3, r0, s_37@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_38@h
        addik r3, r0, s_38@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_39@h
        addik r3, r0, s_39@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_40@h
        addik r3, r0, s_40@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_41@h
        addik r3, r0, s_41@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm s_42@h
        addik r3, r0, s_42@l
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
L131:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_43@h
        addik r3, r0, s_43@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L133@h
        beqi r3, L133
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
L133:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_44@h
        addik r3, r0, s_44@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L135@h
        beqi r3, L135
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
L135:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_45@h
        addik r3, r0, s_45@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L137@h
        beqi r3, L137
        addik r3, r0, 0
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L137:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_46@h
        addik r3, r0, s_46@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L139@h
        beqi r3, L139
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
L139:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_47@h
        addik r3, r0, s_47@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L141@h
        beqi r3, L141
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
L141:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_48@h
        addik r3, r0, s_48@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L145@h
        bnei r3, L145
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_49@h
        addik r3, r0, s_49@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
L145:
        imm L143@h
        beqi r3, L143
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
        imm L146@h
        beqi r3, L146
        imm s_50@h
        addik r3, r0, s_50@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L147@h
        bri L147
L146:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_49@h
        addik r3, r0, s_49@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L148@h
        beqi r3, L148
        imm s_51@h
        addik r3, r0, s_51@l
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
        imm s_52@h
        addik r3, r0, s_52@l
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
        imm s_53@h
        addik r3, r0, s_53@l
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
        imm L149@h
        bri L149
L148:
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
        imm L150@h
        beqi r3, L150
        imm s_54@h
        addik r3, r0, s_54@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm L151@h
        bri L151
L150:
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
L151:
L149:
L147:
        addik r3, r0, 1
        or r1, r19, r0
        lwi r19, r1, 0
        lwi r5, r1, 4
        or r15, r5, r0
        addik r1, r1, 8
        rtsd r15, 8
        nop
L143:
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        swi r3, r19, -8
        imm b_LINE@h
        addik r3, r0, b_LINE@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_55@h
        addik r3, r0, s_55@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_same@h
        brlid r15, f_same
        nop
        addik r1, r1, 8
        imm L152@h
        beqi r3, L152
        lwi r3, r19, -4
        swi r3, r19, -8
L154:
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
        imm L156@h
        beqi r3, L156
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
L156:
        imm L155@h
        beqi r3, L155
        lwi r3, r19, -4
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 1
        lwi r4, r1, 0
        addik r1, r1, 4
        addk r3, r4, r3
        swi r3, r19, -4
        imm L154@h
        bri L154
L155:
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
        imm L157@h
        beqi r3, L157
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
L157:
L152:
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
        imm L159@h
        beqi r3, L159
        imm s_56@h
        addik r3, r0, s_56@l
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
L159:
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
        imm s_57@h
        addik r3, r0, s_57@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_58@h
        addik r3, r0, s_58@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_59@h
        addik r3, r0, s_59@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_60@h
        addik r3, r0, s_60@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_61@h
        addik r3, r0, s_61@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_58@h
        addik r3, r0, s_58@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_62@h
        addik r3, r0, s_62@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_63@h
        addik r3, r0, s_63@l
        addik r1, r1, -4
        swi r3, r1, 0
        addik r3, r0, 0
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_put@h
        brlid r15, f_put
        nop
        addik r1, r1, 20
        imm s_64@h
        addik r3, r0, s_64@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_66@h
        addik r3, r0, s_66@l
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
        imm s_67@h
        addik r3, r0, s_67@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_68@h
        addik r3, r0, s_68@l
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
        imm s_69@h
        addik r3, r0, s_69@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_70@h
        addik r3, r0, s_70@l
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
        imm s_71@h
        addik r3, r0, s_71@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_72@h
        addik r3, r0, s_72@l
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
        imm s_73@h
        addik r3, r0, s_73@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_74@h
        addik r3, r0, s_74@l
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
        imm s_75@h
        addik r3, r0, s_75@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_76@h
        addik r3, r0, s_76@l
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
        imm s_77@h
        addik r3, r0, s_77@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_78@h
        addik r3, r0, s_78@l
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
        imm s_32@h
        addik r3, r0, s_32@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_65@h
        addik r3, r0, s_65@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm s_79@h
        addik r3, r0, s_79@l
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
        imm s_80@h
        addik r3, r0, s_80@l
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
        imm s_81@h
        addik r3, r0, s_81@l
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
        imm s_82@h
        addik r3, r0, s_82@l
        addik r1, r1, -4
        swi r3, r1, 0
        imm f_say@h
        brlid r15, f_say
        nop
        addik r1, r1, 4
        imm f_selftest@h
        brlid r15, f_selftest
        nop
L161:
        imm s_83@h
        addik r3, r0, s_83@l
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
        imm L163@h
        beqi r3, L163
        imm L162@h
        bri L162
L163:
        imm L161@h
        bri L161
L162:
        imm s_84@h
        addik r3, r0, s_84@l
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
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
