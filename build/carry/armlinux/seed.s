# screen.py for ARM 32-bit on Linux (a program of an Android telephone's kernel - the carry)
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
        mov r0, #0x0
        mov r7, #0x1
        svc #0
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
        ldr r0, [pc]
        b . + 8
        .word b_KEY
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_KEY
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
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
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_KEY
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L1
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L1:
        ldr r0, [pc]
        b . + 8
        .word b_KEY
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
        beq L3
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L3:
L5:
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
        beq L6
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
        b L5
L6:
L7:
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
        beq L8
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
        beq L9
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
L9:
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
        b L7
L8:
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
f_say:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
L11:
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
        beq L12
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
        bl f___putc
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L11
L12:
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
f_num:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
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
        beq L13
        mov r0, #0x2d
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f___putc
        add r13, r13, #4
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #8]
L13:
        mov r0, #0xf
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word b_NUM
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
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word b_NUM
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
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
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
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
        str r0, [r11, #8]
L15:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L16
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word b_NUM
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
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
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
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
        str r0, [r11, #8]
        b L15
L16:
        ldr r0, [pc]
        b . + 8
        .word b_NUM
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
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
f_colour:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_RLEN
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_ROFF
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_GLEN
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_GOFF
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BLEN
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BOFF
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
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
f_box:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
L17:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L18
        ldr r2, [pc]
        b . + 8
        .word g_FB
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_LINE
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        mov r0, #0x0
        str r0, [r11, #-12]
L19:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L20
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L21
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        b L22
L21:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L23
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        ldr r1, [r13, #0]
        add r13, r13, #4
        and r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
L23:
L22:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L19
L20:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L17
L18:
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
f_letter:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #16
        mov r0, #0x0
        str r0, [r11, #-4]
L25:
        ldr r0, [pc]
        b . + 8
        .word s_1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L26
        ldr r0, [pc]
        b . + 8
        .word s_1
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
        moveq r0, #1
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
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L25
L26:
        ldr r0, [pc]
        b . + 8
        .word s_2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x23
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        mov r0, #0x0
        str r0, [r11, #-12]
L29:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x7
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L30
        mov r0, #0x0
        str r0, [r11, #-16]
L31:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L32
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x23
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L33
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
L33:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-16]
        b L31
L32:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L29
L30:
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
f_word:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
L35:
        ldr r0, [r11, #24]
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
        beq L36
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_letter
        add r13, r13, #20
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L35
L36:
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
f_shownum:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x64
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
L37:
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
        beq L38
        ldr r0, [r11, #24]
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
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___mod
        add r13, r13, #8
        str r0, [r11, #-12]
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
        bne L41
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L41
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L41:
        cmp r0, #0
        beq L39
        mov r0, #0x30
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_letter
        add r13, r13, #20
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #20]
        mov r0, #0x1
        str r0, [r11, #-8]
L39:
        ldr r0, [r11, #-4]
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
        str r0, [r11, #-4]
        b L37
L38:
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
f_absrange:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x80184575
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L42
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_MAXX
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L44
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_MAXX
        str r0, [r2, #0]
L44:
L42:
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x80184576
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L46
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_MAXY
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L48
        ldr r0, [pc]
        b . + 8
        .word b_ABSBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_MAXY
        str r0, [r2, #0]
L48:
L46:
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
f_inputs:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #16
        ldr r0, [pc]
        b . + 8
        .word s_3
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
L50:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L51
        mov r0, #0x0
        str r0, [r11, #-12]
L52:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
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
        beq L53
        ldr r0, [pc]
        b . + 8
        .word b_PATH
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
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
        b L52
L53:
        ldr r0, [pc]
        b . + 8
        .word b_PATH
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
        ldr r0, [pc]
        b . + 8
        .word b_PATH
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
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        strb r0, [r1]
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_PATH
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x800
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-16]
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
        beq L54
        ldr r0, [pc]
        b . + 8
        .word b_FDS
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_NFD
        ldr r0, [r2, #0]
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
        ldr r0, [r11, #-16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r2, [pc]
        b . + 8
        .word g_NFD
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_NFD
        str r0, [r2, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_absrange
        add r13, r13, #4
L54:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L50
L51:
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
f_caltap:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_SX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_PRX
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_SX
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_SY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_PRY
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_SY
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CN
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CN
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CN
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L56
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L56:
        ldr r2, [pc]
        b . + 8
        .word g_SX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CN
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_SY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CN
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-8]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_SX
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_SY
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CN
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CAL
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
        beq L58
        ldr r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_CLX
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_CTY
        str r0, [r2, #0]
        mov r0, #0x1
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        str r0, [r2, #0]
        b L59
L58:
        ldr r0, [r11, #-4]
        ldr r2, [pc]
        b . + 8
        .word g_CRX
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_CBY
        str r0, [r2, #0]
        mov r0, #0x2
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        str r0, [r2, #0]
L59:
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
f_recalib:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_SX
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_SY
        str r0, [r2, #0]
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CN
        str r0, [r2, #0]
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
f_act:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x14a
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L60
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L60:
        ldr r0, [r11, #8]
        ldr r2, [pc]
        b . + 8
        .word g_LASTCODE
        str r0, [r2, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L62
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L62:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x13a
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L64
        bl f_recalib
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L64:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x67
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L66
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_STEP
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L66:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6c
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L68
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_STEP
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L68:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x69
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L70
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_STEP
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L70:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6a
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L72
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_STEP
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L72:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x130
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L74
        mov r0, #0xf0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        str r0, [r2, #0]
L74:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x131
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L76
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xdc
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        str r0, [r2, #0]
L76:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x134
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L78
        mov r0, #0xf0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xdc
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        str r0, [r2, #0]
L78:
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x133
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L80
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x96
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xf0
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        str r0, [r2, #0]
L80:
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L82
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L82:
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L84
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L84:
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_W
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L86
        ldr r2, [pc]
        b . + 8
        .word g_W
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L86:
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_H
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L88
        ldr r2, [pc]
        b . + 8
        .word g_H
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L88:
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
f_abspoint:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x35
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L90
        ldr r0, [r11, #8]
        ldr r2, [pc]
        b . + 8
        .word g_PRX
        str r0, [r2, #0]
L90:
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x36
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L92
        ldr r0, [r11, #8]
        ldr r2, [pc]
        b . + 8
        .word g_PRY
        str r0, [r2, #0]
L92:
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x35
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        bne L96
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x36
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L96:
        cmp r0, #0
        beq L94
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L97
        ldr r2, [pc]
        b . + 8
        .word g_CRX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CLX
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L99
        ldr r2, [pc]
        b . + 8
        .word g_PRX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CLX
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TX1
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TX0
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CRX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CLX
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TX0
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L99:
        ldr r2, [pc]
        b . + 8
        .word g_CBY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CTY
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L101
        ldr r2, [pc]
        b . + 8
        .word g_PRY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CTY
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TY1
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TY0
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CBY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CTY
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_TY0
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L101:
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L103
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L103:
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L105
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L105:
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_W
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L107
        ldr r2, [pc]
        b . + 8
        .word g_W
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L107:
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_H
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L109
        ldr r2, [pc]
        b . + 8
        .word g_H
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L109:
L97:
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L94:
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
f_pump:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #24
        mov r0, #0x0
        str r0, [r11, #-4]
        mov r0, #0x0
        str r0, [r11, #-8]
L111:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_NFD
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L112
        ldr r0, [pc]
        b . + 8
        .word b_FDS
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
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
        str r0, [r11, #-12]
L113:
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L114
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x9
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        str r0, [r11, #-16]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xb
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        str r0, [r11, #-20]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-24]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L117
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L117:
        cmp r0, #0
        beq L115
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_act
        add r13, r13, #4
        mov r0, #0x1
        str r0, [r11, #-4]
L115:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L120
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x14a
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L120
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L120:
        cmp r0, #0
        beq L118
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L121
        bl f_caltap
L121:
        mov r0, #0x1
        str r0, [r11, #-4]
L118:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L123
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_abspoint
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L125
        mov r0, #0x1
        str r0, [r11, #-4]
L125:
L123:
        b L113
L114:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L111
L112:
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
f_opened:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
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
        beq L127
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_5
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-4]
L127:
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
f_light:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x15
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_7
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_6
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
        ldr r7, [r13, #24]
        ldr r0, [r13, #20]
        ldr r1, [r13, #16]
        ldr r2, [r13, #12]
        ldr r3, [r13, #8]
        ldr r4, [r13, #4]
        ldr r5, [r13, #0]
        add r13, r13, #28
        svc #0
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-4]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L129
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_9
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        ldr r0, [pc]
        b . + 8
        .word s_10
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L129:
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
f_drawn:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #24
        mov r0, #0x0
        str r0, [r11, #-4]
L131:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L132
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_LINE
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_FB
        str r0, [r2, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x18
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x28
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L133
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3c
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-8]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xb
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x28
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x46
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x78
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_11
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x29
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_word
        add r13, r13, #20
        ldr r2, [pc]
        b . + 8
        .word g_CX
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CY
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
        b L134
L133:
        ldr r2, [pc]
        b . + 8
        .word g_TX0
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
        ldr r2, [pc]
        b . + 8
        .word g_TY0
        ldr r0, [r2, #0]
        str r0, [r11, #-16]
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L135
        ldr r2, [pc]
        b . + 8
        .word g_TX1
        ldr r0, [r2, #0]
        str r0, [r11, #-12]
        ldr r2, [pc]
        b . + 8
        .word g_TY1
        ldr r0, [r2, #0]
        str r0, [r11, #-16]
L135:
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3c
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-20]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xf0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xf0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
        ldr r2, [pc]
        b . + 8
        .word g_CN
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L137
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xdc
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x78
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_box
        add r13, r13, #20
L137:
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-24]
        ldr r2, [pc]
        b . + 8
        .word g_CAL
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x50
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x64
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x82
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_shownum
        add r13, r13, #20
L134:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L131
L132:
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x4606
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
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
f_main:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #28
        ldr r0, [pc]
        b . + 8
        .word s_12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        bl f_light
        bl f_opened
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
        beq L139
        ldr r0, [pc]
        b . + 8
        .word s_13
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_num
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_14
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L141:
        mov r0, #0x1d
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
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        b L141
L142:
L139:
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x4611
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4600
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x4602
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_FI
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        ldr r0, [pc]
        b . + 8
        .word b_VI
        ldr r0, [r0, #0]
        str r0, [r11, #-8]
        ldr r0, [pc]
        b . + 8
        .word b_VI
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
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x18
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_BYTES
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x20
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_ROFF
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x24
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_RLEN
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2c
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_GOFF
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_GLEN
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x38
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BOFF
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3c
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_BLEN
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_FI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2c
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        ldr r2, [pc]
        b . + 8
        .word g_LINE
        str r0, [r2, #0]
        ldr r0, [pc]
        b . + 8
        .word b_FI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r11, #-16]
        ldr r0, [pc]
        b . + 8
        .word s_15
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_num
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_16
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_num
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_17
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0xc0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #24]
        ldr r0, [r13, #20]
        ldr r1, [r13, #16]
        ldr r2, [r13, #12]
        ldr r3, [r13, #8]
        ldr r4, [r13, #4]
        ldr r5, [r13, #0]
        add r13, r13, #28
        svc #0
        str r0, [r11, #-20]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L143
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0xfffff000
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L145
        ldr r0, [pc]
        b . + 8
        .word s_18
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_num
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_14
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L147:
        mov r0, #0x1d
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
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        b L147
L148:
L145:
L143:
        mov r0, #0x1
        str r0, [r11, #-24]
        ldr r0, [pc]
        b . + 8
        .word b_VI
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r0, [r0, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L149
        mov r0, #0x2
        str r0, [r11, #-24]
L149:
        ldr r0, [r11, #-8]
        ldr r2, [pc]
        b . + 8
        .word g_W
        str r0, [r2, #0]
        ldr r0, [r11, #-12]
        ldr r2, [pc]
        b . + 8
        .word g_H
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_CS
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_STEP
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r2, [pc]
        b . + 8
        .word g_CS
        ldr r0, [r2, #0]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xff
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        ldr r2, [pc]
        b . + 8
        .word g_CCOL
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_TX0
        str r0, [r2, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r2, [pc]
        b . + 8
        .word g_TY0
        str r0, [r2, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_TX1
        str r0, [r2, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r2, [pc]
        b . + 8
        .word g_TY1
        str r0, [r2, #0]
        bl f_inputs
        ldr r0, [pc]
        b . + 8
        .word s_19
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r2, [pc]
        b . + 8
        .word g_NFD
        ldr r0, [r2, #0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_num
        add r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_20
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_drawn
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_21
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-28]
        mov r0, #0x14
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
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
        cmp r0, #0
        beq L151
        mov r0, #0x1
        str r0, [r11, #-28]
L151:
        ldr r0, [pc]
        b . + 8
        .word b_TS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [pc]
        b . + 8
        .word b_TS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x1c9c380
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
L153:
        mov r0, #0xa2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_TS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        bl f_pump
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L155
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_drawn
        add r13, r13, #20
        b L156
L155:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L157
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_drawn
        add r13, r13, #20
L157:
L156:
        b L153
L154:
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
        .ascii "ARM 32-bit on Linux (a program of an Android telephone's kernel - the carry)"; .byte 0
s_1:
        .ascii "NIUXOSCARY0123456789"; .byte 0
s_2:
        .ascii "#...###..##.#.##..###...##...##...#.###...#....#....#....#....#...###.#...##...##...##...##...##...#.###.#...##...#.#.#...#...#.#.#...##...#.###.#...##...##...##...##...#.###..#####....#.....###.....#....#####..###.#...##....#....#....#...#.###..###.#...##...#######...##...##...#####.#...##...#####.#.#..#..#.#...##...##...#.#.#...#....#....#....#...###.#...##..###.#.###..##...#.###...#...##....#....#....#....#...###..###.#...#....#...#...#...#...#####.###.#...#....#..##.....##...#.###....#...##..#.#.#..#.#####...#....#.######....####.....#....##...#.###..###.#....#....####.#...##...#.###.#####....#...#...#...#....#....#....###.#...##...#.###.#...##...#.###..###.#...##...#.####....#....#.###."; .byte 0
s_3:
        .ascii "/dev/input/event0"; .byte 0
s_4:
        .ascii "/dev/fb0"; .byte 0
s_5:
        .ascii "/dev/graphics/fb0"; .byte 0
s_6:
        .ascii "sysfs"; .byte 0
s_7:
        .ascii "/sys"; .byte 0
s_8:
        .ascii "/sys/class/leds/lcd-backlight/brightness"; .byte 0
s_9:
        .ascii "255"; .byte 0
s_10:
        .ascii "the backlight on"; .byte 10; .byte 0
s_11:
        .ascii "NINUXOS"; .byte 0
s_12:
        .ascii "NinuxOS - the carry: the first program of this Linux kernel"; .byte 10; .byte 0
s_13:
        .ascii "no screen: /dev/fb0 does not open ("; .byte 0
s_14:
        .ascii ")"; .byte 10; .byte 0
s_15:
        .ascii "screen "; .byte 0
s_16:
        .ascii " x "; .byte 0
s_17:
        .byte 10; .byte 0
s_18:
        .ascii "the screen's memory is not given ("; .byte 0
s_19:
        .ascii "keys: "; .byte 0
s_20:
        .ascii " devices"; .byte 10; .byte 0
s_21:
        .ascii "drawn"; .byte 10; .byte 0
        .balign 8
load_end:

        .bss
b_KEY: .skip 8
b_VI: .skip 160
b_FI: .skip 80
b_NUM: .skip 16
b_TS: .skip 8
b_EV: .skip 16
b_FDS: .skip 32
b_PATH: .skip 24
b_ABSBUF: .skip 24
g_NFD: .skip 8
g_LASTCODE: .skip 8
g_CX: .skip 8
g_CY: .skip 8
g_CS: .skip 8
g_STEP: .skip 8
g_CCOL: .skip 8
g_W: .skip 8
g_H: .skip 8
g_MAXX: .skip 8
g_MAXY: .skip 8
g_PRX: .skip 8
g_PRY: .skip 8
g_CAL: .skip 8
g_CLX: .skip 8
g_CRX: .skip 8
g_CTY: .skip 8
g_CBY: .skip 8
g_SX: .skip 8
g_SY: .skip 8
g_CN: .skip 8
g_TX0: .skip 8
g_TY0: .skip 8
g_TX1: .skip 8
g_TY1: .skip 8
g_FB: .skip 8
g_LINE: .skip 8
g_BYTES: .skip 8
g_ROFF: .skip 8
g_RLEN: .skip 8
g_GOFF: .skip 8
g_GLEN: .skip 8
g_BOFF: .skip 8
g_BLEN: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
