# loader.py for ARM 32-bit on Linux (a program of an Android telephone's kernel - the carry)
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
L11:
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
        beq L12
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
L13:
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
        beq L14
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
        beq L15
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        b L16
L15:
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
        beq L17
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
L17:
L16:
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
        b L13
L14:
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
        beq L19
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
L19:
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
L21:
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
        beq L22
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
        b L21
L22:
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
L23:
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
        beq L24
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
        beq L25
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L25:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L23
L24:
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
L27:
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
        beq L28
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
L29:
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
        beq L30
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
        beq L31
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
L31:
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-20]
        b L29
L30:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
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
f_word:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        str r0, [r11, #-4]
L33:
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
        beq L34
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
f_shownum:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L35
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #24]
L35:
        ldr r0, [pc]
        b . + 8
        .word 0x186a0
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
        .word s_3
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
        beq L42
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
        .word s_5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_5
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
        .word s_7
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
        beq L44
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_8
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
L44:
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
f_wsys:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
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
        movlt r0, #1
        cmp r0, #0
        beq L46
        ldr r0, [r11, #-4]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L46:
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-8]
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
        ldr r0, [r11, #-8]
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
f_readminor:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #20
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_9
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
        beq L48
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L48:
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_NUM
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
        str r0, [r11, #-8]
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
        mov r0, #0x0
        str r0, [r11, #-12]
L50:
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
        beq L51
        ldr r0, [pc]
        b . + 8
        .word b_NUM
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3a
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L52
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        mov r0, #0x0
        str r0, [r11, #-16]
L54:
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
        beq L55
        ldr r0, [pc]
        b . + 8
        .word b_NUM
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        str r0, [r11, #-20]
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L56
        ldr r0, [r11, #-16]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L56:
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x39
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L58
        ldr r0, [r11, #-16]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L58:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-20]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x30
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-16]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L54
L55:
        ldr r0, [r11, #-16]
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L52:
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
        b L50
L51:
        mvn r0, #0x1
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
f_receive:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #12
        mov r0, #0x0
        str r0, [r11, #-4]
L60:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L61
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x200
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L62
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L62:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L60
L61:
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x10
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x18
        ldr r1, [r13, #0]
        add r13, r13, #4
        mov r0, r1, lsl r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        orr r0, r1, r0
        str r0, [r11, #-8]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L64
        mvn r0, #0x1
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L64:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0xfdfc
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L66
        mvn r0, #0x2
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L66:
L68:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L69
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x200
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-12]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L70
        mvn r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L70:
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-4]
        b L68
L69:
        ldr r0, [r11, #-8]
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
f_pipe_open:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        ldr r0, [pc]
        b . + 8
        .word s_10
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_11
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_wsys
        add r13, r13, #12
        ldr r0, [pc]
        b . + 8
        .word s_12
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_13
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_wsys
        add r13, r13, #12
        ldr r0, [pc]
        b . + 8
        .word b_TS
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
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
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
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
        bl f_readminor
        str r0, [r11, #-4]
        mov r0, #0xa
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_14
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
        mov r0, #0xe
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_14
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2180
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa00
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_14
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
f_choose:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #36
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_15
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
        beq L72
        mov r0, #0x0
        mov r13, r11
        ldr r11, [r13, #0]
        ldr r2, [r13, #4]
        mov r14, r2
        add r13, r13, #8
        bx lr
L72:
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
        .word s_16
        str r0, [r11, #-8]
        mov r0, #0x0
        str r0, [r11, #-12]
        mov r0, #0x0
        str r0, [r11, #-16]
L74:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xa
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L75
        mov r0, #0x0
        str r0, [r11, #-32]
L76:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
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
        beq L77
        ldr r0, [pc]
        b . + 8
        .word b_KPATH
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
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
        ldr r0, [r11, #-32]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-32]
        b L76
L77:
        ldr r0, [pc]
        b . + 8
        .word b_KPATH
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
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
        .word b_KPATH
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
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
        ldr r0, [r11, #-16]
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
        .word b_KPATH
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
        str r0, [r11, #-36]
        ldr r0, [r11, #-36]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L78
        ldr r0, [pc]
        b . + 8
        .word b_KFD
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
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
        ldr r0, [r11, #-36]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-12]
L78:
        ldr r0, [r11, #-16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-16]
        b L74
L75:
        mov r0, #0x0
        str r0, [r11, #-20]
        mov r0, #0x3c
        str r0, [r11, #-24]
L80:
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movgt r0, #1
        cmp r0, #0
        beq L81
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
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
        beq L82
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #12]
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
        ldr r0, [pc]
        b . + 8
        .word s_17
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xfc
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
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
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
        ldr r0, [pc]
        b . + 8
        .word s_18
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x120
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
        ldr r0, [r11, #12]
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
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe6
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
        bl f_word
        add r13, r13, #20
        mov r0, #0x30
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1e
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
        ldr r0, [r11, #12]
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
        mov r0, #0x3c
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x78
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
        bl f_letter
        add r13, r13, #20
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
L82:
        mov r0, #0x0
        str r0, [r11, #-28]
L84:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L85
        ldr r0, [pc]
        b . + 8
        .word b_KFD
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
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
        str r0, [r11, #-36]
L86:
        mov r0, #0x3
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-36]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_KEV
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
        beq L87
        ldr r0, [pc]
        b . + 8
        .word b_KEV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x8
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        ldrb r0, [r0]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L88
        ldr r0, [pc]
        b . + 8
        .word b_KEV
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
        .word b_KEV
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
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x9e
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L90
        mov r0, #0x1
        str r0, [r11, #-20]
L90:
L88:
        b L86
L87:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-28]
        b L84
L85:
        ldr r0, [r11, #-20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L92
        mov r0, #0x0
        str r0, [r11, #-24]
        b L93
L92:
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
        .word 0x2faf080
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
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
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r0, r1, r0
        str r0, [r11, #-24]
L93:
        b L80
L81:
        mov r0, #0x0
        str r0, [r11, #-28]
L94:
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movlt r0, #1
        cmp r0, #0
        beq L95
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_KFD
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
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
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-28]
        b L94
L95:
        ldr r0, [r11, #-20]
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
f_runc:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #8
        mov r0, #0x2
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
        beq L96
        ldr r0, [pc]
        b . + 8
        .word s_19
        str r0, [r11, #-8]
        ldr r0, [pc]
        b . + 8
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [pc]
        b . + 8
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        mov r0, #0xb
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        mov r0, #0x1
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
L96:
        mov r0, #0x72
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_STATUS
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
f_status:
        sub r13, r13, #8
        mov r2, r14
        str r2, [r13, #4]
        str r11, [r13, #0]
        mov r11, r13
        sub r13, r13, #4
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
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
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x50
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        str r0, [r11, #-4]
        ldr r0, [pc]
        b . + 8
        .word s_20
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #24]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x42
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #20]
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        ldr r0, [pc]
        b . + 8
        .word s_21
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x12
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_word
        add r13, r13, #20
        ldr r0, [r11, #16]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x12
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1e
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xd2
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xe6
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x96
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_shownum
        add r13, r13, #20
        ldr r0, [pc]
        b . + 8
        .word s_22
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x12
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0xc8
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_colour
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_word
        add r13, r13, #20
        ldr r0, [r11, #12]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x12
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x2a
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        ldr r1, [r13, #0]
        add r13, r13, #4
        mul r0, r1, r0
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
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
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        mov r0, #0x78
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
        bl f_shownum
        add r13, r13, #20
        ldr r0, [r11, #8]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x12
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #20]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x3
        ldr r1, [r13, #0]
        add r13, r13, #4
        sub r13, r13, #8
        str r1, [r13, #4]
        str r0, [r13, #0]
        bl f___div
        add r13, r13, #8
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x14
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        mov r0, #0xe6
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
        bl f_word
        add r13, r13, #20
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
        sub r13, r13, #40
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
        beq L98
L100:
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
        b L100
L101:
L98:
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
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_choose
        add r13, r13, #12
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        moveq r0, #1
        cmp r0, #0
        beq L102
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
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_23
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [pc]
        b . + 8
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
        mov r0, #0xb
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_15
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_AV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_EV
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
L102:
        bl f_pipe_open
        str r0, [r11, #-24]
        mov r0, #0x0
        str r0, [r11, #-28]
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_19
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
        str r0, [r11, #-32]
        ldr r0, [r11, #-32]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movge r0, #1
        cmp r0, #0
        beq L104
        mov r0, #0x6
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-32]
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
        bl f_runc
L104:
L106:
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_24
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_status
        add r13, r13, #20
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_receive
        add r13, r13, #4
        str r0, [r11, #-36]
        ldr r0, [r11, #-36]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x0
        ldr r1, [r13, #0]
        add r13, r13, #4
        cmp r1, r0
        mov r0, #0
        movle r0, #1
        cmp r0, #0
        beq L108
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_25
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_status
        add r13, r13, #20
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        .word 0x1dcd6500
        ldr r1, [r13, #0]
        add r13, r13, #4
        str r0, [r1, #0]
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
        b L109
L108:
        mov r0, #0x5
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_19
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x241
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word 0x1ed
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r7, [r13, #12]
        ldr r0, [r13, #8]
        ldr r1, [r13, #4]
        ldr r2, [r13, #0]
        add r13, r13, #16
        svc #0
        str r0, [r11, #-40]
        mov r0, #0x4
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-40]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word b_CBUF
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x4
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-36]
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
        ldr r0, [r11, #-40]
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
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        mov r0, #0x1
        ldr r1, [r13, #0]
        add r13, r13, #4
        add r0, r1, r0
        str r0, [r11, #-28]
        ldr r0, [r11, #-8]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-12]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-24]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-28]
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [pc]
        b . + 8
        .word s_26
        sub r13, r13, #4
        str r0, [r13, #0]
        bl f_status
        add r13, r13, #20
        mov r0, #0x36
        sub r13, r13, #4
        str r0, [r13, #0]
        ldr r0, [r11, #-4]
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
        bl f_runc
L109:
        b L106
L107:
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
        .ascii "/dev/fb0"; .byte 0
s_4:
        .ascii "/dev/graphics/fb0"; .byte 0
s_5:
        .ascii "sysfs"; .byte 0
s_6:
        .ascii "/sys"; .byte 0
s_7:
        .ascii "/sys/class/leds/lcd-backlight/brightness"; .byte 0
s_8:
        .ascii "255"; .byte 0
s_9:
        .ascii "/sys/class/misc/android_adb/dev"; .byte 0
s_10:
        .ascii "/sys/class/usb_composite/adb/enable"; .byte 0
s_11:
        .ascii "1"; .byte 0
s_12:
        .ascii "/sys/class/usb_composite/usb_mass_storage/enable"; .byte 0
s_13:
        .ascii "0"; .byte 0
s_14:
        .ascii "/dev/android_adb"; .byte 0
s_15:
        .ascii "/init.android"; .byte 0
s_16:
        .ascii "/dev/input/event0"; .byte 0
s_17:
        .ascii "NINUXOS"; .byte 0
s_18:
        .ascii "BACK FOR ANDROID"; .byte 0
s_19:
        .ascii "/construct"; .byte 0
s_20:
        .ascii "CONSTRUCTOR"; .byte 0
s_21:
        .ascii "PIPE"; .byte 0
s_22:
        .ascii "LOADED"; .byte 0
s_23:
        .ascii "/init"; .byte 0
s_24:
        .ascii "WAIT"; .byte 0
s_25:
        .ascii "ERR"; .byte 0
s_26:
        .ascii "RUN"; .byte 0
        .balign 8
load_end:

        .bss
b_KEY: .skip 8
b_VI: .skip 160
b_FI: .skip 80
b_NUM: .skip 16
b_FONT: .skip 256
b_LEN: .skip 8
b_AV: .skip 8
b_EV: .skip 8
b_STATUS: .skip 8
b_TS: .skip 8
b_KEV: .skip 16
b_KFD: .skip 40
b_KPATH: .skip 24
b_CBUF: .skip 65536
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
