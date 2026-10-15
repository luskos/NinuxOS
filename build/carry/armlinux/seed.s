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
f_hexval:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x39
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L25
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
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
        mov r0, #0x37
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
f_fontload:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
L27:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xfc
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L28
        ldr r0, [pc]
        b . + 8
        .word b_FONT
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_hexval
        add r13, r13, #4
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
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
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_hexval
        add r13, r13, #4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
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
        b L27
L28:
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
        sub r13, r13, #20
        mov r0, #0x0
        str r0, [r11, #-4]
L29:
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
        beq L30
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
        beq L31
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L31:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L29
L30:
        ldr r0, [pc]
        b . + 8
        .word b_FONT
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x7
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        mov r0, #0x0
        str r0, [r11, #-12]
L33:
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
        beq L34
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        str r0, [r11, #-16]
        mov r0, #0x0
        str r0, [r11, #-20]
L35:
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L36
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, asr r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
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
        beq L37
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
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
L37:
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-20]
        b L35
L36:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L33
L34:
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
L39:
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
        beq L40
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
        b L39
L40:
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
L41:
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
        beq L42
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
        bne L45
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
        bne L45
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L45:
        cmp r0, #0
        beq L43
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
L43:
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
        b L41
L42:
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
L46:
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
        beq L47
        mov r0, #0x0
        str r0, [r11, #-12]
L48:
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
        beq L49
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
        b L48
L49:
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
        beq L50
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
L50:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L46
L47:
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
        beq L52
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L52:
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
        beq L54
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
        b L55
L54:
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
L55:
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
        beq L56
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L56:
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
        beq L58
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L58:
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
        beq L60
        bl f_recalib
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L60:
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
        beq L62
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
L62:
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
        beq L64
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
L64:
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
        beq L66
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
L66:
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
        beq L68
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
L68:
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
        beq L70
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
L70:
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
        beq L72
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
L72:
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
        beq L74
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
L74:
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
        beq L76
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
L76:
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
        beq L78
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L78:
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
        beq L80
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CY
        str r0, [r2, #0]
L80:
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
        beq L82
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
L82:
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
        beq L84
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
L84:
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
        beq L86
        ldr r0, [r11, #8]
        ldr r2, [pc]
        b . + 8
        .word g_PRX
        str r0, [r2, #0]
L86:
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
        beq L88
        ldr r0, [r11, #8]
        ldr r2, [pc]
        b . + 8
        .word g_PRY
        str r0, [r2, #0]
L88:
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
        bne L92
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x36
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L92:
        cmp r0, #0
        beq L90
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
        beq L93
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
        beq L95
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
L95:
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
        beq L97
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
L97:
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
        beq L99
        mov r0, #0x0
        ldr r2, [pc]
        b . + 8
        .word g_CX
        str r0, [r2, #0]
L99:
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
        beq L101
        mov r0, #0x0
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
        beq L103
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
L103:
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
        beq L105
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
L105:
L93:
        mov r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L90:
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
L107:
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
        beq L108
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
L109:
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
        beq L110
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
        beq L113
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movne r0, #1
L113:
        cmp r0, #0
        beq L111
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_act
        add r13, r13, #4
        mov r0, #0x1
        str r0, [r11, #-4]
L111:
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
        beq L116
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
        beq L116
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
L116:
        cmp r0, #0
        beq L114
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
        beq L117
        bl f_caltap
L117:
        mov r0, #0x1
        str r0, [r11, #-4]
L114:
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
        beq L119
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
        beq L121
        mov r0, #0x1
        str r0, [r11, #-4]
L121:
L119:
        b L109
L110:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-8]
        b L107
L108:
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
        beq L123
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
L123:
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
        beq L125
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
L125:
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
        sub r13, r13, #28
        mov r0, #0x0
        str r0, [r11, #-4]
L127:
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
        beq L128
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
        beq L129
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
        .word s_10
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
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x5a
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-12]
        ldr r0, [pc]
        b . + 8
        .word s_11
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4e
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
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
        mov r0, #0x6
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x96
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xd2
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
        b L130
L129:
        ldr r2, [pc]
        b . + 8
        .word g_TX0
        ldr r0, [r2, #0]
        str r0, [r11, #-16]
        ldr r2, [pc]
        b . + 8
        .word g_TY0
        ldr r0, [r2, #0]
        str r0, [r11, #-20]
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
        beq L131
        ldr r2, [pc]
        b . + 8
        .word g_TX1
        ldr r0, [r2, #0]
        str r0, [r11, #-16]
        ldr r2, [pc]
        b . + 8
        .word g_TY1
        ldr r0, [r2, #0]
        str r0, [r11, #-20]
L131:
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
        str r0, [r11, #-24]
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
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
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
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
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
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
        beq L133
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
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
        ldr r0, [r11, #-24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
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
L133:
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
        str r0, [r11, #-28]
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
        ldr r0, [r11, #-28]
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
        ldr r0, [r11, #-28]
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
L130:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L127
L128:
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
        bl f_fontload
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
        beq L135
        ldr r0, [pc]
        b . + 8
        .word s_12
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
        .word s_13
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L137:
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
        b L137
L138:
L135:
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
        beq L139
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
        beq L141
        ldr r0, [pc]
        b . + 8
        .word s_14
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
        .word s_13
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_say
        add r13, r13, #4
L143:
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
        b L143
L144:
L141:
L139:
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
        beq L145
        mov r0, #0x2
        str r0, [r11, #-24]
L145:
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
        beq L147
        mov r0, #0x1
        str r0, [r11, #-28]
L147:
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
L149:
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
        beq L151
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
        b L152
L151:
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
        beq L153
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
L153:
L152:
        b L149
L150:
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
        .ascii "NIUXOSCARY0123456789BDEFGHJKLMPQTVWZ"; .byte 0
s_2:
        .ascii "111915131111110E04040404040E1111111111110E11110A040A11110E11111111110E0F10100E01011E0E11101010110E0E11111F1111111E11111E14121111110A040404040E11131519110E040C040404040E0E11010204081F0E11010601110E02060A121F02021F101E0101110E0E10101E11110E1F0102040808080E11110E11110E0E11110F01010E1E11111E11111E1E11111111111E1F10101E10101F1F10101E1010100E11101711110E1111111F1111110702020202120C111214181412111010101010101F111B15151111111E11111E1010100E11111115120D1F04040404040411111111110A0411111115151B111F01020408101F"; .byte 0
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
        .ascii "NINUXOS"; .byte 0
s_11:
        .ascii "DPAD TOUCH OK"; .byte 0
s_12:
        .ascii "no screen: /dev/fb0 does not open ("; .byte 0
s_13:
        .ascii ")"; .byte 10; .byte 0
s_14:
        .ascii "the screen's memory is not given ("; .byte 0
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
b_FONT: .skip 256
g_NFD: .skip 8
g_LASTCODE: .skip 8
g_CX: .skip 8
g_CY: .skip 8
g_CS: .skip 8
g_STEP: .skip 8
g_CCOL: .skip 8
g_W: .skip 8
g_H: .skip 8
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
