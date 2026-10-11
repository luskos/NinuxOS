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
f_puts:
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
        beq L15
        mov r0, #0x2d
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #8]
        rsb r0, r0, #0
        str r0, [r11, #8]
L15:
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
        beq L17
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
L17:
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
L19:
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
        beq L21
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
L21:
        cmp r0, #0
        beq L20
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
        b L19
L20:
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
L22:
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
        beq L23
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L22
L23:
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
L24:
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
        beq L26
        mov r0, #0x20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
L25:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L24
L26:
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
        beq L27
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L27:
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
L29:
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
        beq L31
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
        beq L32
        ldr r0, [r11, #-8]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L32:
L30:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L29
L31:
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
        beq L34
        ldr r0, [r11, #12]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_1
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
L34:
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
        .word s_2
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
        .word s_3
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
        .word s_4
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        mov r0, #0x2
        str r0, [r11, #-4]
        mov r0, #0x64
        str r0, [r11, #-16]
L36:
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
        beq L38
        mov r0, #0x2
        str r0, [r11, #-8]
        mov r0, #0x1
        str r0, [r11, #-12]
L39:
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
        beq L40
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
        beq L41
        mov r0, #0x0
        str r0, [r11, #-12]
        b L40
L41:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L39
L40:
        ldr r0, [r11, #-12]
        cmp r0, #0
        beq L43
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
L43:
L37:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L36
L38:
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
        .word s_5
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
L45:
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
        beq L47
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
L46:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L45
L47:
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
L48:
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
        beq L50
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
L49:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L48
L50:
        ldr r0, [pc]
        b . + 8
        .word s_6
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
        beq L51
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L51:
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
        .word s_7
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
        .word s_8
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
        beq L53
        ldr r0, [pc]
        b . + 8
        .word s_9
        str r0, [r11, #8]
L53:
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
        beq L55
        mov r0, #0x1f
        str r0, [r11, #-4]
L55:
        mov r0, #0x0
        str r0, [r11, #-8]
        ldr r0, [r11, #-4]
        str r0, [r11, #-20]
L57:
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
        beq L59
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
L58:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L57
L59:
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
L60:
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
        beq L62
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
L63:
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
        beq L65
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
        beq L66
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
L66:
L64:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L63
L65:
L61:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L60
L62:
        ldr r0, [pc]
        b . + 8
        .word s_10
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
        .word s_11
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
        .word s_12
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
        .word s_13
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
        .word s_14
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
        .word s_15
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
        .word s_16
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
        .word s_17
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
        .word s_18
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
        .word s_19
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
        .word s_3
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
f_free_place:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [pc]
        b . + 8
        .word b_SLOTS
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_USED
        ldr r0, [r2, #0]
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
        mov r0, #0x40000
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x100
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L68
        ldr r0, [pc]
        b . + 8
        .word s_20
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
L68:
        ldr r0, [pc]
        b . + 8
        .word s_21
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        bl f_free_place
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_22
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word b_SLOTS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x40000
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_free_place
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_23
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
L70:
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
        beq L71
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
        beq L72
        b L70
L72:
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
        beq L76
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x39
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L76:
        cmp r0, #0
        beq L74
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L75
L74:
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
        beq L79
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x66
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L79:
        cmp r0, #0
        beq L77
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x57
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L78
L77:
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
        beq L82
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
L82:
        cmp r0, #0
        beq L80
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x37
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        b L81
L80:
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
        beq L83
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L83:
L81:
L78:
L75:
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
        beq L85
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
L85:
        b L70
L71:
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
        sub r13, r13, #28
        mov r0, #0x40000
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x100
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L87
        bl f_room
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L87:
        bl f_free_place
        str r0, [r11, #-4]
        mov r0, #0x28
        str r0, [r11, #-8]
        ldr r0, [pc]
        b . + 8
        .word s_24
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-12]
L89:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L90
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
        beq L91
        ldr r0, [pc]
        b . + 8
        .word s_25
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
L91:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L89
L90:
        ldr r0, [r11, #-4]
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
        str r0, [r11, #-16]
        ldr r0, [r11, #-4]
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
        str r0, [r11, #-20]
        ldr r0, [r11, #-4]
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
        beq L93
        ldr r0, [r11, #-4]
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
        beq L93
        ldr r0, [r11, #-4]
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
        beq L93
        ldr r0, [r11, #-4]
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
        cmp r0, #0
        beq L93
        ldr r0, [r11, #-4]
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
L93:
        str r0, [r11, #-24]
        ldr r0, [r11, #-24]
        cmp r0, #0
        beq L94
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
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L94
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L94
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L94
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_SLOTS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x40000
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L94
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
L94:
        str r0, [r11, #-24]
L95:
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
        beq L97
        b L96
L97:
        ldr r0, [r11, #-24]
        cmp r0, #0
        beq L101
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L101:
        cmp r0, #0
        beq L99
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L99:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L95
L96:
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
        bne L104
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L104:
        cmp r0, #0
        beq L102
        ldr r0, [pc]
        b . + 8
        .word s_26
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
L102:
L105:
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
        beq L106
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L105
L106:
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_SLOTS
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_USED
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word s_27
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-4]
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
        .word s_28
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_puts
        add r13, r13, #4
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_putn
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_29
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
L107:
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
        beq L109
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
        .word s_30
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
L108:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L107
L109:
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
        .word s_31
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
L110:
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
        beq L112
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
        beq L115
        ldr r0, [r11, #-8]
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_32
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
L115:
        cmp r0, #0
        beq L113
        ldr r0, [pc]
        b . + 8
        .word s_30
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
        .word s_33
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_run
        add r13, r13, #8
L113:
L111:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L110
L112:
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
L116:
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
        beq L118
        b L116
L118:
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
        beq L120
        b L117
L120:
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
        bne L124
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x7f
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L124:
        cmp r0, #0
        beq L122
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
        beq L125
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
L125:
        b L116
L122:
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
        beq L129
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
L129:
        cmp r0, #0
        beq L127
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
L127:
        b L116
L117:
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
L130:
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
        beq L132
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
L132:
        cmp r0, #0
        beq L131
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L130
L131:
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
        beq L133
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
L135:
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
        beq L136
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L135
L136:
L133:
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
        beq L137
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L137:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_34
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L139
        ldr r0, [pc]
        b . + 8
        .word s_35
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_36
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_37
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_38
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_39
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_40
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_41
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_42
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
L139:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_43
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L141
        bl f_listing
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L141:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_44
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L143
        bl f_selftest
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L143:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_45
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L145
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L145:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_46
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L147
        bl f_room
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L147:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_47
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L149
        bl f_load
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L149:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_48
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        bne L153
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_49
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
L153:
        cmp r0, #0
        beq L151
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
        beq L154
        ldr r0, [pc]
        b . + 8
        .word s_50
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L155
L154:
        ldr r0, [pc]
        b . + 8
        .word b_LINE
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_49
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L156
        ldr r0, [pc]
        b . + 8
        .word s_51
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
        .word s_52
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
        .word s_53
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
        b L157
L156:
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
        beq L158
        ldr r0, [pc]
        b . + 8
        .word s_54
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        b L159
L158:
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
L159:
L157:
L155:
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L151:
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
        .word s_55
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_same
        add r13, r13, #8
        cmp r0, #0
        beq L160
        ldr r0, [r11, #-4]
        str r0, [r11, #-8]
L162:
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
        beq L164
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
L164:
        cmp r0, #0
        beq L163
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L162
L163:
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
        beq L165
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
L165:
L160:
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
        beq L167
        ldr r0, [pc]
        b . + 8
        .word s_56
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
L167:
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
        .word s_57
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_58
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_59
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_60
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_61
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_58
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_62
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_63
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_put
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_64
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_66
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
        .word s_67
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_68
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
        .word s_69
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_70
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
        .word s_71
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_72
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
        .word s_73
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_74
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
        .word s_75
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_76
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
        .word s_77
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_78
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
        .word s_32
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_65
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_79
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
        .word s_80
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
        .word s_81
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
        .word s_82
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        bl f_selftest
L169:
        ldr r0, [pc]
        b . + 8
        .word s_83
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
        beq L171
        b L170
L171:
        b L169
L170:
        ldr r0, [pc]
        b . + 8
        .word s_84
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
