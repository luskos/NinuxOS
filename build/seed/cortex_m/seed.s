# Seed.asmo for ARM Cortex-M3
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .syntax unified
        .thumb
        .word boot_stack_top, boot + 1    @ the table a Cortex-M starts by
        .rept 14
        .word halted + 1
        .endr
        .text
boot:
        movw r2, #:lower16:boot_stack_top
        movt r2, #:upper16:boot_stack_top
        mov sp, r2
        bl f___start
halted:
        b.w halted
f___start:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        bl f_main
        b.w halted
f___putc:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
L1:
        movw r0, #0xc018
        movt r0, #0x4000
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        and.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L2
        b.w L1
L2:
        movw r0, #0xc000
        movt r0, #0x4000
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f___getc:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #0xc018
        movt r0, #0x4000
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        and.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L3
        movw r0, #0xffff
        movt r0, #0xffff
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L3:
        movw r0, #0xc000
        movt r0, #0x4000
        ldrb r0, [r0]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_puts:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
L5:
        ldr r0, [r7, #8]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L6
        ldr r0, [r7, #8]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #8]
        b.w L5
L6:
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_nl:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #0xd
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        movw r0, #0xa
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_say:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        bl f_nl
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_putn:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L7
        movw r0, #0x2d
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        ldr r0, [r7, #8]
        rsb.w r0, r0, #0
        str r0, [r7, #8]
L7:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L9
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
L9:
        movw r0, #0x30
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r3, r1, r0
        mls r0, r3, r0, r1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_same:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
L11:
        ldr r0, [r7, #12]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L13
        ldr r0, [r7, #12]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L13:
        cmp r0, #0
        bne . + 6
        b.w L12
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #12]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #8]
        b.w L11
L12:
        ldr r0, [r7, #12]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_length:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        movw r0, #0x0
        str r0, [r7, #-4]
L14:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L15
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L14
L15:
        ldr r0, [r7, #-4]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_pad:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_length
        addw sp, sp, #4
        str r0, [r7, #-4]
        ldr r0, [r7, #8]
        str r0, [r7, #-8]
L16:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L18
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
L17:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L16
L18:
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_put:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L19
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L19:
        movw r0, #:lower16:b_CAB
        movt r0, #:upper16:b_CAB
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #24]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        str r0, [r2, #0]
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_find:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #12
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        str r0, [r7, #-12]
L21:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L23
        movw r0, #:lower16:b_CAB
        movt r0, #:upper16:b_CAB
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        ldr r0, [r7, #-8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L24
        ldr r0, [r7, #-8]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L24:
L22:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L21
L23:
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_run:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-4]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L26
        ldr r0, [r7, #12]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_1
        movt r0, #:upper16:s_1
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L26:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        blx r0
        addw sp, sp, #4
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_hello:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #:lower16:s_2
        movt r0, #:upper16:s_2
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_0
        movt r0, #:upper16:s_0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_3
        movt r0, #:upper16:s_3
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_primes:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #16
        movw r0, #:lower16:s_4
        movt r0, #:upper16:s_4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x2
        str r0, [r7, #-4]
        movw r0, #0x64
        str r0, [r7, #-16]
L28:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L30
        movw r0, #0x2
        str r0, [r7, #-8]
        movw r0, #0x1
        str r0, [r7, #-12]
L31:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        ble . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L32
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r3, r1, r0
        mls r0, r3, r0, r1
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L33
        movw r0, #0x0
        str r0, [r7, #-12]
        b.w L32
L33:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L31
L32:
        ldr r0, [r7, #-12]
        cmp r0, #0
        bne . + 6
        b.w L35
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
L35:
L29:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L28
L30:
        bl f_nl
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_fib:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #20
        movw r0, #:lower16:s_5
        movt r0, #:upper16:s_5
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r0, #0x1
        str r0, [r7, #-8]
        movw r0, #0x0
        str r0, [r7, #-12]
        movw r0, #0x17
        str r0, [r7, #-20]
L37:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L39
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-16]
        ldr r0, [r7, #-8]
        str r0, [r7, #-4]
        ldr r0, [r7, #-16]
        str r0, [r7, #-8]
L38:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
        b.w L37
L39:
        bl f_nl
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_total:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #12
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r0, #0x1
        str r0, [r7, #-8]
        movw r0, #0x65
        str r0, [r7, #-12]
L40:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L42
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
L41:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L40
L42:
        movw r0, #:lower16:s_6
        movt r0, #:upper16:s_6
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        bl f_nl
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_move:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L43
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L43:
        ldr r0, [r7, #20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_move
        addw sp, sp, #16
        movw r2, #:lower16:g_MOVES
        movt r2, #:upper16:g_MOVES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        movw r2, #:lower16:g_MOVES
        movt r2, #:upper16:g_MOVES
        str r0, [r2, #0]
        ldr r0, [r7, #20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #16]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_move
        addw sp, sp, #16
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_hanoi:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #0x0
        movw r2, #:lower16:g_MOVES
        movt r2, #:upper16:g_MOVES
        str r0, [r2, #0]
        movw r0, #0xa
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_move
        addw sp, sp, #16
        movw r0, #:lower16:s_7
        movt r0, #:upper16:s_7
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r2, #:lower16:g_MOVES
        movt r2, #:upper16:g_MOVES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_8
        movt r0, #:upper16:s_8
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_sort:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #28
        ldr r0, [r7, #8]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L45
        movw r0, #:lower16:s_9
        movt r0, #:upper16:s_9
        str r0, [r7, #8]
L45:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_length
        addw sp, sp, #4
        str r0, [r7, #-4]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1f
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L47
        movw r0, #0x1f
        str r0, [r7, #-4]
L47:
        movw r0, #0x0
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
        str r0, [r7, #-20]
L49:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L51
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
L50:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L49
L51:
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        movw r0, #0x0
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
        str r0, [r7, #-24]
L52:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-24]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L54
        movw r0, #0x0
        str r0, [r7, #-12]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-28]
L55:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L57
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L58
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        str r0, [r7, #-16]
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
L58:
L56:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
        b.w L55
L57:
L53:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L52
L54:
        movw r0, #:lower16:s_10
        movt r0, #:upper16:s_10
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:b_WORK
        movt r0, #:upper16:b_WORK
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_11
        movt r0, #:upper16:s_11
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_bits:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #16
        movw r0, #0x7
        str r0, [r7, #-4]
        movw r0, #0xfffa
        movt r0, #0xffff
        str r0, [r7, #-8]
        movw r0, #0xc
        str r0, [r7, #-12]
        movw r0, #0x7530
        str r0, [r7, #-16]
        movw r0, #:lower16:s_12
        movt r0, #:upper16:s_12
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_13
        movt r0, #:upper16:s_13
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_14
        movt r0, #:upper16:s_14
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x1
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        lsl.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_15
        movt r0, #:upper16:s_15
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x9
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        asr.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_16
        movt r0, #:upper16:s_16
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_17
        movt r0, #:upper16:s_17
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r3, r1, r0
        mls r0, r3, r0, r1
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_18
        movt r0, #:upper16:s_18
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        eor.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_19
        movt r0, #:upper16:s_19
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        mvn.w r0, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_3
        movt r0, #:upper16:s_3
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_echo:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_listing:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #12
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        str r0, [r7, #-12]
L60:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L62
        movw r0, #:lower16:b_CAB
        movt r0, #:upper16:b_CAB
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        movw r0, #:lower16:s_20
        movt r0, #:upper16:s_20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_pad
        addw sp, sp, #8
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x6
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_pad
        addw sp, sp, #8
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
L61:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L60
L62:
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_selftest:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #12
        movw r0, #:lower16:s_21
        movt r0, #:upper16:s_21
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        str r0, [r7, #-12]
L63:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L65
        movw r0, #:lower16:b_CAB
        movt r0, #:upper16:b_CAB
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L68
        ldr r0, [r7, #-8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_22
        movt r0, #:upper16:s_22
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L68:
        cmp r0, #0
        bne . + 6
        b.w L66
        movw r0, #:lower16:s_20
        movt r0, #:upper16:s_20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_pad
        addw sp, sp, #8
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_23
        movt r0, #:upper16:s_23
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_run
        addw sp, sp, #8
L66:
L64:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L63
L65:
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_readline:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r0, #0x0
        str r0, [r7, #-4]
L69:
        bl f___getc
        str r0, [r7, #-8]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L71
        b.w L69
L71:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xd
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L73
        b.w L70
L73:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L77
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x7f
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L77:
        cmp r0, #0
        bne . + 6
        b.w L75
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L78
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-4]
        movw r0, #0x8
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        movw r0, #0x8
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
L78:
        b.w L69
L75:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L82
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
L82:
        cmp r0, #0
        bne . + 6
        b.w L80
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
L80:
        b.w L69
L70:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        bl f_nl
        ldr r0, [r7, #-4]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_command:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #12
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        str r0, [r7, #-4]
L83:
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L85
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L85:
        cmp r0, #0
        bne . + 6
        b.w L84
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L83
L84:
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L86
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
L88:
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L89
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L88
L89:
L86:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L90
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L90:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_24
        movt r0, #:upper16:s_24
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L92
        movw r0, #:lower16:s_25
        movt r0, #:upper16:s_25
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_26
        movt r0, #:upper16:s_26
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_27
        movt r0, #:upper16:s_27
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_28
        movt r0, #:upper16:s_28
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_29
        movt r0, #:upper16:s_29
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_30
        movt r0, #:upper16:s_30
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L92:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_31
        movt r0, #:upper16:s_31
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L94
        bl f_listing
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L94:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_32
        movt r0, #:upper16:s_32
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L96
        bl f_selftest
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L96:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_33
        movt r0, #:upper16:s_33
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L98
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L98:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_34
        movt r0, #:upper16:s_34
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        beq . + 6
        b.w L102
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_35
        movt r0, #:upper16:s_35
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
L102:
        cmp r0, #0
        bne . + 6
        b.w L100
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_find
        addw sp, sp, #4
        str r0, [r7, #-12]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L103
        movw r0, #:lower16:s_36
        movt r0, #:upper16:s_36
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L104
L103:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_35
        movt r0, #:upper16:s_35
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L105
        movw r0, #:lower16:s_37
        movt r0, #:upper16:s_37
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_38
        movt r0, #:upper16:s_38
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_39
        movt r0, #:upper16:s_39
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L106
L105:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L107
        movw r0, #:lower16:s_40
        movt r0, #:upper16:s_40
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L108
L107:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
L108:
L106:
L104:
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L100:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        str r0, [r7, #-8]
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_41
        movt r0, #:upper16:s_41
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L109
        ldr r0, [r7, #-4]
        str r0, [r7, #-8]
L111:
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L113
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L113:
        cmp r0, #0
        bne . + 6
        b.w L112
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L111
L112:
        ldr r0, [r7, #-4]
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x20
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L114
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
L114:
L109:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_find
        addw sp, sp, #4
        str r0, [r7, #-12]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L116
        movw r0, #:lower16:s_42
        movt r0, #:upper16:s_42
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L116:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_run
        addw sp, sp, #8
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_main:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #:lower16:s_43
        movt r0, #:upper16:s_43
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_44
        movt r0, #:upper16:s_44
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_45
        movt r0, #:upper16:s_45
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_46
        movt r0, #:upper16:s_46
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_47
        movt r0, #:upper16:s_47
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_44
        movt r0, #:upper16:s_44
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_48
        movt r0, #:upper16:s_48
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_49
        movt r0, #:upper16:s_49
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_50
        movt r0, #:upper16:s_50
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_52
        movt r0, #:upper16:s_52
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_hello
        movt r0, #:upper16:f_hello
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_53
        movt r0, #:upper16:s_53
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_54
        movt r0, #:upper16:s_54
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_primes
        movt r0, #:upper16:f_primes
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_55
        movt r0, #:upper16:s_55
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_56
        movt r0, #:upper16:s_56
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_fib
        movt r0, #:upper16:f_fib
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_57
        movt r0, #:upper16:s_57
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_58
        movt r0, #:upper16:s_58
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_total
        movt r0, #:upper16:f_total
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_59
        movt r0, #:upper16:s_59
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_60
        movt r0, #:upper16:s_60
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_hanoi
        movt r0, #:upper16:f_hanoi
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_61
        movt r0, #:upper16:s_61
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_62
        movt r0, #:upper16:s_62
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_sort
        movt r0, #:upper16:f_sort
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_63
        movt r0, #:upper16:s_63
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_64
        movt r0, #:upper16:s_64
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_bits
        movt r0, #:upper16:f_bits
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_22
        movt r0, #:upper16:s_22
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_65
        movt r0, #:upper16:s_65
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:f_echo
        movt r0, #:upper16:f_echo
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        bl f_nl
        movw r0, #:lower16:s_66
        movt r0, #:upper16:s_66
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_0
        movt r0, #:upper16:s_0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_67
        movt r0, #:upper16:s_67
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_68
        movt r0, #:upper16:s_68
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        bl f_selftest
L118:
        movw r0, #:lower16:s_69
        movt r0, #:upper16:s_69
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        bl f_readline
        bl f_command
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L120
        b.w L119
L120:
        b.w L118
L119:
        movw r0, #:lower16:s_70
        movt r0, #:upper16:s_70
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w halted
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
        .balign 8
s_0:
        .ascii "ARM Cortex-M3"; .byte 0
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
        .ascii "  "; .byte 0
s_21:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_22:
        .ascii "echo"; .byte 0
s_23:
        .byte 0
s_24:
        .ascii "help"; .byte 0
s_25:
        .ascii "list            the objects of the cabinet"; .byte 0
s_26:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_27:
        .ascii "meta NAME       its META"; .byte 0
s_28:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_29:
        .ascii "selftest        every program called"; .byte 0
s_30:
        .ascii "off             the machine stops"; .byte 0
s_31:
        .ascii "list"; .byte 0
s_32:
        .ascii "selftest"; .byte 0
s_33:
        .ascii "off"; .byte 0
s_34:
        .ascii "show"; .byte 0
s_35:
        .ascii "meta"; .byte 0
s_36:
        .ascii "No such object in the cabinet."; .byte 0
s_37:
        .ascii "name:"; .byte 0
s_38:
        .ascii "  type:"; .byte 0
s_39:
        .ascii "  what:"; .byte 0
s_40:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_41:
        .ascii "run"; .byte 0
s_42:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_43:
        .ascii "readme"; .byte 0
s_44:
        .ascii "text"; .byte 0
s_45:
        .ascii "what this is"; .byte 0
s_46:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_47:
        .ascii "rules"; .byte 0
s_48:
        .ascii "the rules of the system"; .byte 0
s_49:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_50:
        .ascii "hello"; .byte 0
s_51:
        .ascii "app"; .byte 0
s_52:
        .ascii "a greeting"; .byte 0
s_53:
        .ascii "primes"; .byte 0
s_54:
        .ascii "the primes below 100"; .byte 0
s_55:
        .ascii "fib"; .byte 0
s_56:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_57:
        .ascii "total"; .byte 0
s_58:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_59:
        .ascii "hanoi"; .byte 0
s_60:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_61:
        .ascii "sort"; .byte 0
s_62:
        .ascii "the letters of a text put in order"; .byte 0
s_63:
        .ascii "bits"; .byte 0
s_64:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_65:
        .ascii "what was typed, said back"; .byte 0
s_66:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_67:
        .ascii "Cabinet: "; .byte 0
s_68:
        .ascii " objects. Type 'help'."; .byte 0
s_69:
        .ascii "ninux> "; .byte 0
s_70:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 16384
boot_stack_top: .skip 0
