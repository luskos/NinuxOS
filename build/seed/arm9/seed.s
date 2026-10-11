# Seed.asmo for ARM 32-bit (ARM926, the older A32 instructions)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .arm
        .text
boot:
        ldr r13, [pc]
        b . + 8
        .word boot_stack_top
        bl f___start
halted:
        b halted
f___start:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0x2
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        str r0, [r2, #0]
        bl f_main
        b halted
f___putc:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
L1:
        ldr r0, [pc]
        b . + 8
        .word 0x101f1018
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L2
        b L1
L2:
        ldr r0, [pc]
        b . + 8
        .word 0x101f1000
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f___getc:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [pc]
        b . + 8
        .word 0x101f1018
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L3
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L3:
        ldr r0, [pc]
        b . + 8
        .word 0x101f1000
        ldrb r0, [r0]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f___div:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x1
        str r0, [r11, #-8]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L5
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L5:
L7:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L8
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        str r0, [r11, #8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        str r0, [r11, #-8]
        b L7
L8:
L9:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L10
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L11
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #12]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        str r0, [r11, #-4]
L11:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        str r0, [r11, #8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        str r0, [r11, #-8]
        b L9
L10:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f___mod:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_puts:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
L13:
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L14
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #8]
        b L13
L14:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_putn:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L15
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
L15:
        mov r0, #0x30
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___mod
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_nl:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0xd
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0xa
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_head:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0x20
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_seal:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        eor r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        eor r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        eor r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5b4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        eor r0, r1, r0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_write:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5b4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5d4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #24]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_fill:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r0, [r11, #12]
        str r0, [r11, #-8]
L17:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L19
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L18:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L17
L19:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_start:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xf
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mvn r0, #0xf
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        str r0, [r2, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mvn r0, #0xf
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_TM_FAULTS
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x100
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L20
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        str r0, [r2, #0]
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L20:
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe5
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_fill
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_write
        add r13, r13, #20
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_inside:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_holds:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_sound:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-4]
        ldr r0, [r11, #8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5b4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        bne L24
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L24:
        cmp r0, #0
        beq L22
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L22:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        bne L27
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
L27:
        cmp r0, #0
        beq L25
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L25:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L28
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5d4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L28:
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_next:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_sound
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L31
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L31:
        cmp r0, #0
        beq L29
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L29:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #8]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L32
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L32:
        ldr r0, [r11, #8]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_find:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L34
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L34:
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-4]
L36:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L37
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L40
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L40:
        cmp r0, #0
        beq L38
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L38:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-4]
        b L36
L37:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_free:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-8]
L41:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L43
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L43:
        cmp r0, #0
        beq L42
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L44
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_holds
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
L44:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-8]
        b L41
L42:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_largest:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-8]
L46:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L48
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L48:
        cmp r0, #0
        beq L47
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L51
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L52
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_holds
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_holds
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
L52:
L51:
        cmp r0, #0
        beq L49
        ldr r0, [r11, #-8]
        str r0, [r11, #-4]
L49:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-8]
        b L46
L47:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_may:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        bl f_tm_free
        str r0, [r11, #-4]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L53
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L53:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1000
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L55
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L55:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_give:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #32
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L59
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        bne L59
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        bne L59
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_may
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
L59:
        cmp r0, #0
        beq L57
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L57:
        bl f_tm_head
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xf
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mvn r0, #0xf
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-8]
L60:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L61
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L64
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L64
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L65
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L65:
L64:
        cmp r0, #0
        beq L62
        b L61
L62:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-8]
        b L60
L61:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L66
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L66:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L68
        ldr r0, [r11, #-12]
        str r0, [r11, #-4]
L68:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        str r0, [r11, #-16]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-20]
        mov r0, #0x0
        str r0, [r11, #-24]
        mov r0, #0x0
        str r0, [r11, #-28]
        ldr r0, [r11, #-20]
        str r0, [r11, #-32]
L70:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L72
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe5
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L73
        mov r0, #0x1
        str r0, [r11, #-24]
L73:
L71:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-28]
        b L70
L72:
        ldr r0, [r11, #-24]
        cmp r0, #0
        beq L75
        ldr r2, [pc]
        b . + 8
        .word g_TM_FAULTS
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_TM_FAULTS
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word s_1
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
L75:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L77
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_write
        add r13, r13, #20
L77:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_write
        add r13, r13, #20
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_head
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_fill
        add r13, r13, #12
        ldr r0, [r11, #-16]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_take:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #20
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_find
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L81
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        bne L81
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L81:
        cmp r0, #0
        beq L79
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L79:
        ldr r0, [r11, #-4]
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-12]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-16]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L84
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L84
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_sound
        add r13, r13, #4
L84:
        cmp r0, #0
        beq L82
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
L82:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L87
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5d4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L87:
        cmp r0, #0
        beq L85
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-20]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L90
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_sound
        add r13, r13, #4
        cmp r0, #0
        beq L90
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L90:
        cmp r0, #0
        beq L88
        ldr r0, [r11, #-20]
        str r0, [r11, #-8]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
L88:
L85:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe5
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_fill
        add r13, r13, #12
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_write
        add r13, r13, #20
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_hand:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_find
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L93
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        bne L93
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L93
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L93:
        cmp r0, #0
        beq L91
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L91:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_lock:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_find
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L96
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        bne L96
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L96:
        cmp r0, #0
        beq L94
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L94:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_whose:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_find
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L97
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L97:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_off:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x1
        str r0, [r11, #-8]
L99:
        ldr r0, [r11, #-8]
        cmp r0, #0
        beq L101
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L101:
        cmp r0, #0
        beq L100
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
L102:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L103
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L106
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L107
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L107:
L106:
        cmp r0, #0
        beq L104
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_take
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        mov r0, #0x1
        str r0, [r11, #-8]
        b L103
L104:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-12]
        b L102
L103:
        b L99
L100:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_leave:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L108
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L108:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_off
        add r13, r13, #8
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_end_call:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L110
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L110:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_off
        add r13, r13, #8
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_list:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L112
        ldr r0, [pc]
        b . + 8
        .word s_2
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L112:
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-4]
L114:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L115
        ldr r0, [pc]
        b . + 8
        .word s_3
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_5
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L116
        ldr r0, [pc]
        b . + 8
        .word s_6
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        b L117
L116:
        ldr r0, [pc]
        b . + 8
        .word s_7
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L118
        ldr r0, [pc]
        b . + 8
        .word s_8
        b L119
L118:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L120
        ldr r0, [pc]
        b . + 8
        .word s_9
        b L121
L120:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L122
        ldr r0, [pc]
        b . + 8
        .word s_10
        b L123
L122:
        ldr r0, [pc]
        b . + 8
        .word s_11
L123:
L121:
L119:
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L124
        ldr r0, [pc]
        b . + 8
        .word s_12
        b L125
L124:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L126
        ldr r0, [pc]
        b . + 8
        .word s_13
        b L127
L126:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L128
        ldr r0, [pc]
        b . + 8
        .word s_14
        b L129
L128:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L130
        ldr r0, [pc]
        b . + 8
        .word s_15
        b L131
L130:
        ldr r0, [pc]
        b . + 8
        .word s_16
L131:
L129:
L127:
L125:
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
L117:
        bl f_tm_nl
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-4]
        b L114
L115:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_tm_check:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #32
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
L132:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L134
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L134:
        cmp r0, #0
        beq L133
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-16]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_sound
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L135
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word s_17
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [r11, #-12]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5b4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        bne L139
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_seal
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L139:
        cmp r0, #0
        beq L137
        ldr r0, [pc]
        b . + 8
        .word s_18
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L137:
        ldr r0, [pc]
        b . + 8
        .word s_19
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
        b L136
L135:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L140
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        str r0, [r11, #-20]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_holds
        add r13, r13, #4
        str r0, [r11, #-24]
        mov r0, #0x0
        str r0, [r11, #-28]
        ldr r0, [r11, #-24]
        str r0, [r11, #-32]
L142:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L144
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe5
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L145
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word s_21
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_22
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
        b L144
L145:
L143:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-28]
        b L142
L144:
L140:
L136:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_next
        add r13, r13, #4
        str r0, [r11, #-12]
        b L132
L133:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L147
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word s_23
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_puts
        add r13, r13, #4
        bl f_tm_nl
L147:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_puts:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
L149:
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L150
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #8]
        b L149
L150:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_nl:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0xd
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0xa
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_say:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        bl f_nl
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_putn:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L151
        mov r0, #0x2d
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #8]
        rsb r0, r0, #0
        str r0, [r11, #8]
L151:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L153
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
L153:
        mov r0, #0x30
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___mod
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_same:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
L155:
        ldr r0, [r11, #12]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L157
        ldr r0, [r11, #12]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L157:
        cmp r0, #0
        beq L156
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #12]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #8]
        b L155
L156:
        ldr r0, [r11, #12]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_length:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
L158:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L159
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L158
L159:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_pad:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_length
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #8]
        str r0, [r11, #-8]
L160:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L162
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
L161:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L160
L162:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_put:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L163
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L163:
        ldr r0, [pc]
        b . + 8
        .word b_CAB
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        str r0, [r2, #0]
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_find:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
L165:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L167
        ldr r0, [pc]
        b . + 8
        .word b_CAB
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L168
        ldr r0, [r11, #-8]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L168:
L166:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L165
L167:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_run:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L170
        ldr r0, [r11, #12]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_24
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L170:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        blx r0
        add r13, r13, #4
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_hello:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [pc]
        b . + 8
        .word s_25
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_22
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_primes:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #16
        ldr r0, [pc]
        b . + 8
        .word s_26
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x2
        str r0, [r11, #-4]
        mov r0, #0x64
        str r0, [r11, #-16]
L172:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L174
        mov r0, #0x2
        str r0, [r11, #-8]
        mov r0, #0x1
        str r0, [r11, #-12]
L175:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L176
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___mod
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L177
        mov r0, #0x0
        str r0, [r11, #-12]
        b L176
L177:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L175
L176:
        ldr r0, [r11, #-12]
        cmp r0, #0
        beq L179
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
L179:
L173:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L172
L174:
        bl f_nl
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_fib:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_27
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x1
        str r0, [r11, #-8]
        mov r0, #0x0
        str r0, [r11, #-12]
        mov r0, #0x17
        str r0, [r11, #-20]
L181:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L183
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-16]
        ldr r0, [r11, #-8]
        str r0, [r11, #-4]
        ldr r0, [r11, #-16]
        str r0, [r11, #-8]
L182:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L181
L183:
        bl f_nl
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_total:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x1
        str r0, [r11, #-8]
        mov r0, #0x65
        str r0, [r11, #-12]
L184:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L186
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
L185:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L184
L186:
        ldr r0, [pc]
        b . + 8
        .word s_28
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        bl f_nl
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_move:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L187
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L187:
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_move
        add r13, r13, #16
        ldr r2, [pc]
        b . + 8
        .word g_MOVES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_MOVES
        str r0, [r2, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_move
        add r13, r13, #16
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_hanoi:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_MOVES
        str r0, [r2, #0]
        mov r0, #0xa
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_move
        add r13, r13, #16
        ldr r0, [pc]
        b . + 8
        .word s_29
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_MOVES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_30
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_sort:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #28
        ldr r0, [r11, #8]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L189
        ldr r0, [pc]
        b . + 8
        .word s_31
        str r0, [r11, #8]
L189:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_length
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1f
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L191
        mov r0, #0x1f
        str r0, [r11, #-4]
L191:
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        str r0, [r11, #-20]
L193:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L195
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L194:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L193
L195:
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        str r0, [r11, #-24]
L196:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L198
        mov r0, #0x0
        str r0, [r11, #-12]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-28]
L199:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L201
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L202
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        str r0, [r11, #-16]
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L202:
L200:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L199
L201:
L197:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L196
L198:
        ldr r0, [pc]
        b . + 8
        .word s_32
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word b_WORK
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_33
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_bits:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #16
        mov r0, #0x7
        str r0, [r11, #-4]
        mvn r0, #0x5
        str r0, [r11, #-8]
        mov r0, #0xc
        str r0, [r11, #-12]
        ldr r0, [pc]
        b . + 8
        .word 0x7530
        str r0, [r11, #-16]
        ldr r0, [pc]
        b . + 8
        .word s_34
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_35
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_36
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_37
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x9
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_38
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_39
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___mod
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_40
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        eor r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_41
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        mvn r0, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_22
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_echo:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_room:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L204
        ldr r0, [pc]
        b . + 8
        .word s_42
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L204:
        bl f_tm_largest
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L206
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_holds
        add r13, r13, #4
        str r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_may
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L208
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_may
        add r13, r13, #4
        str r0, [r11, #-8]
L208:
L206:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x40
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L210
        ldr r0, [pc]
        b . + 8
        .word s_43
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L210:
        ldr r0, [pc]
        b . + 8
        .word s_44
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_45
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_46
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_hexin:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #16
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
L212:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L213
        bl f___getc
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L214
        b L212
L214:
        mvn r0, #0x0
        str r0, [r11, #-16]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L218
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x39
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L218:
        cmp r0, #0
        beq L216
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L217
L216:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x61
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L221
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x66
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L221:
        cmp r0, #0
        beq L219
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x57
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L220
L219:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x41
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L224
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L224:
        cmp r0, #0
        beq L222
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x37
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L223
L222:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L225
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L225:
L223:
L220:
L217:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L227
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
L227:
        b L212
L213:
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_load:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #36
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L229
        bl f_room
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L229:
        mov r0, #0x28
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word s_47
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-8]
L231:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L232
        bl f_hexin
        str r0, [r11, #-28]
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L233
        ldr r0, [pc]
        b . + 8
        .word s_48
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L233:
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L231
L232:
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-12]
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-16]
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4f
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L235
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4d
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L235
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x53
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L235
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x41
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L235:
        str r0, [r11, #-20]
        ldr r0, [r11, #-20]
        cmp r0, #0
        beq L236
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L236
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L236
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L236
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L236:
        str r0, [r11, #-20]
        mov r0, #0x0
        str r0, [r11, #-24]
        ldr r0, [r11, #-20]
        cmp r0, #0
        beq L237
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_give
        add r13, r13, #20
        str r0, [r11, #-24]
L237:
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L239
        mov r0, #0x0
        str r0, [r11, #-32]
        ldr r0, [r11, #-4]
        str r0, [r11, #-36]
L241:
        ldr r0, [r11, #-32]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-36]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L243
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_HEADBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L242:
        ldr r0, [r11, #-32]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-32]
        b L241
L243:
L239:
L244:
        bl f_hexin
        str r0, [r11, #-28]
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L246
        b L245
L246:
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L250
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L250:
        cmp r0, #0
        beq L248
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L248:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L244
L245:
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L253
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L253:
        cmp r0, #0
        beq L251
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L254
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_take
        add r13, r13, #4
L254:
        ldr r0, [pc]
        b . + 8
        .word s_49
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L251:
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_lock
        add r13, r13, #4
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x18
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1c
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_OWNER
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word s_50
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_51
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_52
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_drop:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #20
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_find
        add r13, r13, #4
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L256
        ldr r0, [pc]
        b . + 8
        .word s_53
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L256:
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L258
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_whose
        add r13, r13, #4
        str r0, [r11, #-8]
L258:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L260
        ldr r0, [pc]
        b . + 8
        .word s_54
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L260:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_leave
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word b_CAB
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
L262:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L263
        mov r0, #0x0
        str r0, [r11, #-16]
        mov r0, #0x5
        str r0, [r11, #-20]
L264:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L266
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
L265:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-16]
        b L264
L266:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L262
L263:
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word s_55
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_trial:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #24
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L267
        ldr r0, [pc]
        b . + 8
        .word s_56
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L267:
        mov r0, #0x7
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x64
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_give
        add r13, r13, #20
        str r0, [r11, #-4]
        mov r0, #0x7
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3e8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_give
        add r13, r13, #20
        str r0, [r11, #-8]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x40
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_give
        add r13, r13, #20
        str r0, [r11, #-12]
        ldr r0, [pc]
        b . + 8
        .word s_57
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        bl f_tm_list
        ldr r0, [pc]
        b . + 8
        .word s_58
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_whose
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_59
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x9
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_hand
        add r13, r13, #8
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_whose
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_60
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_61
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x7
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_free
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_give
        add r13, r13, #20
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L269
        ldr r0, [pc]
        b . + 8
        .word s_62
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L270
L269:
        ldr r0, [pc]
        b . + 8
        .word s_63
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L270:
        ldr r0, [pc]
        b . + 8
        .word s_64
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x7
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_end_call
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_66
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_find
        add r13, r13, #4
        str r0, [r11, #-16]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-20]
        bl f_tm_largest
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_inside
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x28
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-24]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        bl f_tm_check
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_67
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x5d4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe5
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        mov r0, #0x7
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_leave
        add r13, r13, #4
        mov r0, #0x9
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_leave
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_68
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        bl f_tm_check
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_69
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        bl f_tm_list
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_listing:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
L271:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L273
        ldr r0, [pc]
        b . + 8
        .word b_CAB
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [pc]
        b . + 8
        .word s_70
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_pad
        add r13, r13, #8
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_pad
        add r13, r13, #8
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L272:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L271
L273:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_selftest:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        ldr r0, [pc]
        b . + 8
        .word s_71
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
L274:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L276
        ldr r0, [pc]
        b . + 8
        .word b_CAB
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L279
        ldr r0, [r11, #-8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_72
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L279:
        cmp r0, #0
        beq L277
        ldr r0, [pc]
        b . + 8
        .word s_70
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_pad
        add r13, r13, #8
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_73
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_run
        add r13, r13, #8
L277:
L275:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L274
L276:
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_readline:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x0
        str r0, [r11, #-4]
L280:
        bl f___getc
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L282
        b L280
L282:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xd
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L284
        b L281
L284:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L288
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x7f
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L288:
        cmp r0, #0
        beq L286
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L289
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-4]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
L289:
        b L280
L286:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L293
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L293:
        cmp r0, #0
        beq L291
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
L291:
        b L280
L281:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        bl f_nl
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_command:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        str r0, [r11, #-4]
L294:
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L296
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L296:
        cmp r0, #0
        beq L295
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L294
L295:
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L297
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
L299:
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L300
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L299
L300:
L297:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L301
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L301:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_74
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L303
        ldr r0, [pc]
        b . + 8
        .word s_75
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_76
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_77
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_78
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_79
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_80
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_81
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_82
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_83
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_84
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_85
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_86
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L303:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_87
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L305
        bl f_listing
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L305:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_88
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L307
        bl f_selftest
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L307:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_89
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L309
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L309:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_90
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L311
        bl f_room
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L311:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_91
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L313
        bl f_load
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L313:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_92
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L315
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_drop
        add r13, r13, #4
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L315:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_93
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L317
        bl f_tm_list
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L317:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_94
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L319
        bl f_tm_check
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_95
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L319:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_96
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L321
        bl f_trial
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L321:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_97
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        bne L325
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_98
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
L325:
        cmp r0, #0
        beq L323
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_find
        add r13, r13, #4
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L326
        ldr r0, [pc]
        b . + 8
        .word s_53
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L327
L326:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_98
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L328
        ldr r0, [pc]
        b . + 8
        .word s_99
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_100
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_101
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L329
L328:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L330
        ldr r0, [pc]
        b . + 8
        .word s_102
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L331
L330:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L331:
L329:
L327:
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L323:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        str r0, [r11, #-8]
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_103
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L332
        ldr r0, [r11, #-4]
        str r0, [r11, #-8]
L334:
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L336
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L336:
        cmp r0, #0
        beq L335
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L334
L335:
        ldr r0, [r11, #-4]
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L337
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
L337:
L332:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_find
        add r13, r13, #4
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L339
        ldr r0, [pc]
        b . + 8
        .word s_104
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L339:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_run
        add r13, r13, #8
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
f_main:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [pc]
        b . + 8
        .word s_105
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_106
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_107
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_108
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_109
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_106
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_110
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_111
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_112
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_114
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_hello
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_115
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_116
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_primes
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_117
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_118
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_fib
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_119
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_120
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_total
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_121
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_122
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_hanoi
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_123
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_124
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_sort
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_125
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_126
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_bits
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_72
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_113
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_127
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word f_echo
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        bl f_nl
        ldr r0, [pc]
        b . + 8
        .word b_SLOTS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x40000
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_tm_start
        add r13, r13, #8
        ldr r0, [pc]
        b . + 8
        .word s_128
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_129
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_COUNT
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_130
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_131
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_TM_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_132
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        bl f_selftest
L341:
        ldr r0, [pc]
        b . + 8
        .word s_133
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        bl f_readline
        bl f_command
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L343
        b L342
L343:
        b L341
L342:
        ldr r0, [pc]
        b . + 8
        .word s_134
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b halted
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
        .balign 8
s_0:
        .ascii "ARM 32-bit (ARM926, the older A32 instructions)"; .byte 0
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
