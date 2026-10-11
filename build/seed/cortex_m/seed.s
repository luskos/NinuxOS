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
        movw r0, #0x2
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        str r0, [r2, #0]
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
f_tm_puts:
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
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_tm_putn:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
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
        b.w L7
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
L7:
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
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_tm_nl:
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
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
f_tm_head:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        movw r0, #0x20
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
f_tm_seal:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        eor.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        eor.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        eor.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5b4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        eor.w r0, r1, r0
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
f_tm_write:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5b4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #24]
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
        ldr r0, [r7, #24]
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
        ldr r0, [r7, #24]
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
        ldr r0, [r7, #24]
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
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5d4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #24]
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
f_tm_fill:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r0, #0x0
        str r0, [r7, #-4]
        ldr r0, [r7, #12]
        str r0, [r7, #-8]
L9:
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
        b.w L11
        ldr r0, [r7, #16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
L10:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L9
L11:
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
f_tm_start:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xf
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xfff0
        movt r0, #0xffff
        ldr r1, [sp, #0]
        addw sp, sp, #4
        and.w r0, r1, r0
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        str r0, [r2, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xfff0
        movt r0, #0xffff
        ldr r1, [sp, #0]
        addw sp, sp, #4
        and.w r0, r1, r0
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        str r0, [r2, #0]
        movw r0, #0x0
        movw r2, #:lower16:g_TM_FAULTS
        movt r2, #:upper16:g_TM_FAULTS
        str r0, [r2, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x100
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L12
        movw r0, #0x0
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        str r0, [r2, #0]
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L12:
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xe5
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_fill
        addw sp, sp, #12
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_write
        addw sp, sp, #20
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
f_tm_inside:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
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
f_tm_holds:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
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
f_tm_sound:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-4]
        ldr r0, [r7, #8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5b4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L16
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L16:
        cmp r0, #0
        bne . + 6
        b.w L14
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L14:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L19
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
L19:
        cmp r0, #0
        bne . + 6
        b.w L17
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L17:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L20
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5d4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L20:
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
f_tm_next:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_sound
        addw sp, sp, #4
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
        b.w L23
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L23:
        cmp r0, #0
        bne . + 6
        b.w L21
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L21:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #8]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L24
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L24:
        ldr r0, [r7, #8]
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
f_tm_find:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L26:
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-4]
L28:
        ldr r0, [r7, #-4]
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
        b.w L29
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L32
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
L32:
        cmp r0, #0
        bne . + 6
        b.w L30
        ldr r0, [r7, #-4]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L30:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-4]
        b.w L28
L29:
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
f_tm_free:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-8]
L33:
        ldr r0, [r7, #-8]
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
        b.w L35
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L35:
        cmp r0, #0
        bne . + 6
        b.w L34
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
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L36
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_holds
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
L36:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-8]
        b.w L33
L34:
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
f_tm_largest:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-8]
L38:
        ldr r0, [r7, #-8]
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
        b.w L40
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L40:
        cmp r0, #0
        bne . + 6
        b.w L39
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
        beq . + 6
        b.w L44
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_holds
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_holds
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
L44:
L43:
        cmp r0, #0
        bne . + 6
        b.w L41
        ldr r0, [r7, #-8]
        str r0, [r7, #-4]
L41:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-8]
        b.w L38
L39:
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
f_tm_may:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        bl f_tm_free
        str r0, [r7, #-4]
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L45
        ldr r0, [r7, #-4]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L45:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1000
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-4]
        ldr r0, [r7, #-4]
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
        b.w L47
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L47:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sdiv r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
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
f_tm_give:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #32
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        beq . + 6
        b.w L51
        ldr r0, [r7, #20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L51
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L51
        ldr r0, [r7, #20]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_may
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bgt . + 6
        mov.w r0, #0
L51:
        cmp r0, #0
        bne . + 6
        b.w L49
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L49:
        bl f_tm_head
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #20]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xf
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xfff0
        movt r0, #0xffff
        ldr r1, [sp, #0]
        addw sp, sp, #4
        and.w r0, r1, r0
        str r0, [r7, #-4]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-8]
L52:
        ldr r0, [r7, #-8]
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
        b.w L53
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
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L56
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
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L56
        ldr r0, [r7, #8]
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
        beq . + 6
        b.w L57
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L57:
L56:
        cmp r0, #0
        bne . + 6
        b.w L54
        b.w L53
L54:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-8]
        b.w L52
L53:
        ldr r0, [r7, #-8]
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
        b.w L58
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L58:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-12]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L60
        ldr r0, [r7, #-12]
        str r0, [r7, #-4]
L60:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        str r0, [r7, #-16]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-20]
        movw r0, #0x0
        str r0, [r7, #-24]
        movw r0, #0x0
        str r0, [r7, #-28]
        ldr r0, [r7, #-20]
        str r0, [r7, #-32]
L62:
        ldr r0, [r7, #-28]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-32]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L64
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xe5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L65
        movw r0, #0x1
        str r0, [r7, #-24]
L65:
L63:
        ldr r0, [r7, #-28]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-28]
        b.w L62
L64:
        ldr r0, [r7, #-24]
        cmp r0, #0
        bne . + 6
        b.w L67
        movw r2, #:lower16:g_TM_FAULTS
        movt r2, #:upper16:g_TM_FAULTS
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        movw r2, #:lower16:g_TM_FAULTS
        movt r2, #:upper16:g_TM_FAULTS
        str r0, [r2, #0]
        movw r0, #:lower16:s_1
        movt r0, #:upper16:s_1
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
L67:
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
        b.w L69
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_write
        addw sp, sp, #20
L69:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #24]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_write
        addw sp, sp, #20
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_head
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_fill
        addw sp, sp, #12
        ldr r0, [r7, #-16]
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
f_tm_take:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #20
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_find
        addw sp, sp, #4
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
        beq . + 6
        b.w L73
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L73
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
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
L73:
        cmp r0, #0
        bne . + 6
        b.w L71
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L71:
        ldr r0, [r7, #-4]
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-12]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-16]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L76
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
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
        b.w L76
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_sound
        addw sp, sp, #4
L76:
        cmp r0, #0
        bne . + 6
        b.w L74
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
L74:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L79
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5d4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L79:
        cmp r0, #0
        bne . + 6
        b.w L77
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-20]
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L82
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_sound
        addw sp, sp, #4
        cmp r0, #0
        bne . + 6
        b.w L82
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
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
L82:
        cmp r0, #0
        bne . + 6
        b.w L80
        ldr r0, [r7, #-20]
        str r0, [r7, #-8]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
L80:
L77:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xe5
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_fill
        addw sp, sp, #12
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_write
        addw sp, sp, #20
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
f_tm_hand:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        ldr r0, [r7, #12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_find
        addw sp, sp, #4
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
        beq . + 6
        b.w L85
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L85
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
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
        beq . + 6
        b.w L85
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
L85:
        cmp r0, #0
        bne . + 6
        b.w L83
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L83:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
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
f_tm_lock:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_find
        addw sp, sp, #4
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
        beq . + 6
        b.w L88
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L88
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L88:
        cmp r0, #0
        bne . + 6
        b.w L86
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L86:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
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
f_tm_whose:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #4
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_find
        addw sp, sp, #4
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
        b.w L89
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L89:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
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
f_tm_off:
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
L91:
        ldr r0, [r7, #-8]
        cmp r0, #0
        bne . + 6
        b.w L93
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L93:
        cmp r0, #0
        bne . + 6
        b.w L92
        movw r0, #0x0
        str r0, [r7, #-8]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-12]
L94:
        ldr r0, [r7, #-12]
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
        b.w L95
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
        ldr r0, [r7, #12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L98
        ldr r0, [r7, #8]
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
        beq . + 6
        b.w L99
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L99:
L98:
        cmp r0, #0
        bne . + 6
        b.w L96
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_take
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        movw r0, #0x1
        str r0, [r7, #-8]
        b.w L95
L96:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-12]
        b.w L94
L95:
        b.w L91
L92:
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
f_tm_leave:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L100
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L100:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_off
        addw sp, sp, #8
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
f_tm_end_call:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L102
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L102:
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_off
        addw sp, sp, #8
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
f_tm_list:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        b.w L104
        movw r0, #:lower16:s_2
        movt r0, #:upper16:s_2
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L104:
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-4]
L106:
        ldr r0, [r7, #-4]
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
        b.w L107
        movw r0, #:lower16:s_3
        movt r0, #:upper16:s_3
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_4
        movt r0, #:upper16:s_4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_5
        movt r0, #:upper16:s_5
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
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
        b.w L108
        movw r0, #:lower16:s_6
        movt r0, #:upper16:s_6
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        b.w L109
L108:
        movw r0, #:lower16:s_7
        movt r0, #:upper16:s_7
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-8]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L110
        movw r0, #:lower16:s_8
        movt r0, #:upper16:s_8
        b.w L111
L110:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L112
        movw r0, #:lower16:s_9
        movt r0, #:upper16:s_9
        b.w L113
L112:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L114
        movw r0, #:lower16:s_10
        movt r0, #:upper16:s_10
        b.w L115
L114:
        movw r0, #:lower16:s_11
        movt r0, #:upper16:s_11
L115:
L113:
L111:
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-8]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L116
        movw r0, #:lower16:s_12
        movt r0, #:upper16:s_12
        b.w L117
L116:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L118
        movw r0, #:lower16:s_13
        movt r0, #:upper16:s_13
        b.w L119
L118:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L120
        movw r0, #:lower16:s_14
        movt r0, #:upper16:s_14
        b.w L121
L120:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L122
        movw r0, #:lower16:s_15
        movt r0, #:upper16:s_15
        b.w L123
L122:
        movw r0, #:lower16:s_16
        movt r0, #:upper16:s_16
L123:
L121:
L119:
L117:
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
L109:
        bl f_tm_nl
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-4]
        b.w L106
L107:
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
f_tm_check:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #32
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r0, #0x0
        str r0, [r7, #-8]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        str r0, [r7, #-12]
L124:
        ldr r0, [r7, #-12]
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
        b.w L126
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L126:
        cmp r0, #0
        bne . + 6
        b.w L125
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-16]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_sound
        addw sp, sp, #4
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
        b.w L127
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        movw r0, #:lower16:s_17
        movt r0, #:upper16:s_17
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5b4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        beq . + 6
        b.w L131
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_seal
        addw sp, sp, #4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L131:
        cmp r0, #0
        bne . + 6
        b.w L129
        movw r0, #:lower16:s_18
        movt r0, #:upper16:s_18
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
        ldr r0, [r7, #-4]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L129:
        movw r0, #:lower16:s_19
        movt r0, #:upper16:s_19
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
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
        bl f_tm_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_20
        movt r0, #:upper16:s_20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
        b.w L128
L127:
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
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L132
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        str r0, [r7, #-20]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_holds
        addw sp, sp, #4
        str r0, [r7, #-24]
        movw r0, #0x0
        str r0, [r7, #-28]
        ldr r0, [r7, #-24]
        str r0, [r7, #-32]
L134:
        ldr r0, [r7, #-28]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-32]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L136
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xe5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L137
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        movw r0, #:lower16:s_21
        movt r0, #:upper16:s_21
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_FROM
        movt r2, #:upper16:g_TM_FROM
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_22
        movt r0, #:upper16:s_22
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
        b.w L136
L137:
L135:
        ldr r0, [r7, #-28]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-28]
        b.w L134
L136:
L132:
L128:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_next
        addw sp, sp, #4
        str r0, [r7, #-12]
        b.w L124
L125:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L139
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        movw r0, #:lower16:s_23
        movt r0, #:upper16:s_23
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_puts
        addw sp, sp, #4
        bl f_tm_nl
L139:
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
f_puts:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
L141:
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
        b.w L142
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
        b.w L141
L142:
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
        b.w L143
        movw r0, #0x2d
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
        ldr r0, [r7, #8]
        rsb.w r0, r0, #0
        str r0, [r7, #8]
L143:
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
        b.w L145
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
L145:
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
L147:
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
        b.w L149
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
L149:
        cmp r0, #0
        bne . + 6
        b.w L148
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
        b.w L147
L148:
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
L150:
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
        b.w L151
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L150
L151:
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
L152:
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
        b.w L154
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f___putc
        addw sp, sp, #4
L153:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L152
L154:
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
        b.w L155
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L155:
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
L157:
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
        b.w L159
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
        b.w L160
        ldr r0, [r7, #-8]
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L160:
L158:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L157
L159:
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
        b.w L162
        ldr r0, [r7, #12]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_24
        movt r0, #:upper16:s_24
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
L162:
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
        movw r0, #:lower16:s_25
        movt r0, #:upper16:s_25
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
        movw r0, #:lower16:s_22
        movt r0, #:upper16:s_22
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
        movw r0, #:lower16:s_26
        movt r0, #:upper16:s_26
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x2
        str r0, [r7, #-4]
        movw r0, #0x64
        str r0, [r7, #-16]
L164:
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
        b.w L166
        movw r0, #0x2
        str r0, [r7, #-8]
        movw r0, #0x1
        str r0, [r7, #-12]
L167:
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
        b.w L168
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
        b.w L169
        movw r0, #0x0
        str r0, [r7, #-12]
        b.w L168
L169:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L167
L168:
        ldr r0, [r7, #-12]
        cmp r0, #0
        bne . + 6
        b.w L171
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
L171:
L165:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L164
L166:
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
        movw r0, #:lower16:s_27
        movt r0, #:upper16:s_27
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
L173:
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
        b.w L175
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
L174:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
        b.w L173
L175:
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
L176:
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
        b.w L178
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
L177:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L176
L178:
        movw r0, #:lower16:s_28
        movt r0, #:upper16:s_28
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
        b.w L179
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L179:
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
        movw r0, #:lower16:s_29
        movt r0, #:upper16:s_29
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
        movw r0, #:lower16:s_30
        movt r0, #:upper16:s_30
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
        b.w L181
        movw r0, #:lower16:s_31
        movt r0, #:upper16:s_31
        str r0, [r7, #8]
L181:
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
        b.w L183
        movw r0, #0x1f
        str r0, [r7, #-4]
L183:
        movw r0, #0x0
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
        str r0, [r7, #-20]
L185:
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
        b.w L187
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
L186:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L185
L187:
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
L188:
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
        b.w L190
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
L191:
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
        b.w L193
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
        b.w L194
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
L194:
L192:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-12]
        b.w L191
L193:
L189:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L188
L190:
        movw r0, #:lower16:s_32
        movt r0, #:upper16:s_32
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
        movw r0, #:lower16:s_33
        movt r0, #:upper16:s_33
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
        movw r0, #:lower16:s_34
        movt r0, #:upper16:s_34
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x20
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_35
        movt r0, #:upper16:s_35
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
        movw r0, #:lower16:s_36
        movt r0, #:upper16:s_36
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
        movw r0, #:lower16:s_37
        movt r0, #:upper16:s_37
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
        movw r0, #:lower16:s_38
        movt r0, #:upper16:s_38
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
        movw r0, #:lower16:s_39
        movt r0, #:upper16:s_39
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
        movw r0, #:lower16:s_40
        movt r0, #:upper16:s_40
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
        movw r0, #:lower16:s_41
        movt r0, #:upper16:s_41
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
        movw r0, #:lower16:s_22
        movt r0, #:upper16:s_22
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
f_room:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #8
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        b.w L196
        movw r0, #:lower16:s_42
        movt r0, #:upper16:s_42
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
L196:
        bl f_tm_largest
        str r0, [r7, #-4]
        movw r0, #0x0
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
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
        b.w L198
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_holds
        addw sp, sp, #4
        str r0, [r7, #-8]
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_may
        addw sp, sp, #4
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
        b.w L200
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_may
        addw sp, sp, #4
        str r0, [r7, #-8]
L200:
L198:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x40
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L202
        movw r0, #:lower16:s_43
        movt r0, #:upper16:s_43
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
L202:
        movw r0, #:lower16:s_44
        movt r0, #:upper16:s_44
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_45
        movt r0, #:upper16:s_45
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_46
        movt r0, #:upper16:s_46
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
f_hexin:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #16
        movw r0, #0x0
        str r0, [r7, #-4]
        movw r0, #0x0
        str r0, [r7, #-8]
L204:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L205
        bl f___getc
        str r0, [r7, #-12]
        ldr r0, [r7, #-12]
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
        b.w L206
        b.w L204
L206:
        movw r0, #0xffff
        movt r0, #0xffff
        str r0, [r7, #-16]
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x30
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L210
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x39
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        ble . + 6
        mov.w r0, #0
L210:
        cmp r0, #0
        bne . + 6
        b.w L208
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x30
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-16]
        b.w L209
L208:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x61
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L213
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x66
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        ble . + 6
        mov.w r0, #0
L213:
        cmp r0, #0
        bne . + 6
        b.w L211
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x57
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-16]
        b.w L212
L211:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x41
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L216
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x46
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        ble . + 6
        mov.w r0, #0
L216:
        cmp r0, #0
        bne . + 6
        b.w L214
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x37
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-16]
        b.w L215
L214:
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L217
        movw r0, #0xffff
        movt r0, #0xffff
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L217:
L215:
L212:
L209:
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L219
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
L219:
        b.w L204
L205:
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
f_load:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #36
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        b.w L221
        bl f_room
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L221:
        movw r0, #0x28
        str r0, [r7, #-4]
        movw r0, #:lower16:s_47
        movt r0, #:upper16:s_47
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #0x0
        str r0, [r7, #-8]
L223:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L224
        bl f_hexin
        str r0, [r7, #-28]
        ldr r0, [r7, #-28]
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
        b.w L225
        movw r0, #:lower16:s_48
        movt r0, #:upper16:s_48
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
L225:
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L223
L224:
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-12]
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        str r0, [r7, #-16]
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4f
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L227
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4d
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L227
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x53
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L227
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x41
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
L227:
        str r0, [r7, #-20]
        ldr r0, [r7, #-20]
        cmp r0, #0
        bne . + 6
        b.w L228
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        beq . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L228
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L228
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bge . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L228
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
        blt . + 6
        mov.w r0, #0
L228:
        str r0, [r7, #-20]
        movw r0, #0x0
        str r0, [r7, #-24]
        ldr r0, [r7, #-20]
        cmp r0, #0
        bne . + 6
        b.w L229
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_give
        addw sp, sp, #20
        str r0, [r7, #-24]
L229:
        ldr r0, [r7, #-24]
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
        b.w L231
        movw r0, #0x0
        str r0, [r7, #-32]
        ldr r0, [r7, #-4]
        str r0, [r7, #-36]
L233:
        ldr r0, [r7, #-32]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-36]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L235
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-32]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:b_HEADBUF
        movt r0, #:upper16:b_HEADBUF
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-32]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldrb r0, [r0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
L234:
        ldr r0, [r7, #-32]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-32]
        b.w L233
L235:
L231:
L236:
        bl f_hexin
        str r0, [r7, #-28]
        ldr r0, [r7, #-28]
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
        b.w L238
        b.w L237
L238:
        ldr r0, [r7, #-24]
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
        b.w L242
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
L242:
        cmp r0, #0
        bne . + 6
        b.w L240
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-8]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-28]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
L240:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-8]
        b.w L236
L237:
        ldr r0, [r7, #-24]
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
        beq . + 6
        b.w L245
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
L245:
        cmp r0, #0
        bne . + 6
        b.w L243
        ldr r0, [r7, #-24]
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
        b.w L246
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_take
        addw sp, sp, #4
L246:
        movw r0, #:lower16:s_49
        movt r0, #:upper16:s_49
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
L243:
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_lock
        addw sp, sp, #4
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x18
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1c
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xc
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        movw r2, #:lower16:g_OWNER
        movt r2, #:upper16:g_OWNER
        str r0, [r2, #0]
        movw r0, #:lower16:s_50
        movt r0, #:upper16:s_50
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #:lower16:s_51
        movt r0, #:upper16:s_51
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_52
        movt r0, #:upper16:s_52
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
f_drop:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #20
        ldr r0, [r7, #8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_find
        addw sp, sp, #4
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
        b.w L248
        movw r0, #:lower16:s_53
        movt r0, #:upper16:s_53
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
L248:
        movw r0, #0x0
        str r0, [r7, #-8]
        ldr r0, [r7, #-4]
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
        b.w L250
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x10
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_whose
        addw sp, sp, #4
        str r0, [r7, #-8]
L250:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        blt . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L252
        movw r0, #:lower16:s_54
        movt r0, #:upper16:s_54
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
L252:
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_leave
        addw sp, sp, #4
        movw r0, #:lower16:b_CAB
        movt r0, #:upper16:b_CAB
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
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
        str r0, [r7, #-12]
L254:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-12]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        cmp r1, r0
        mov.w r0, #1
        bne . + 6
        mov.w r0, #0
        cmp r0, #0
        bne . + 6
        b.w L255
        movw r0, #0x0
        str r0, [r7, #-16]
        movw r0, #0x5
        str r0, [r7, #-20]
L256:
        ldr r0, [r7, #-16]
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
        b.w L258
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        mul r0, r1, r0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
L257:
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-16]
        b.w L256
L258:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x14
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L254
L255:
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        movw r2, #:lower16:g_COUNT
        movt r2, #:upper16:g_COUNT
        str r0, [r2, #0]
        movw r0, #:lower16:s_55
        movt r0, #:upper16:s_55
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
f_trial:
        subw sp, sp, #8
        mov r2, lr
        str r2, [sp, #4]
        str r7, [sp, #0]
        mov r7, sp
        subw sp, sp, #24
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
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
        b.w L259
        movw r0, #:lower16:s_56
        movt r0, #:upper16:s_56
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
L259:
        movw r0, #0x7
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x64
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_give
        addw sp, sp, #20
        str r0, [r7, #-4]
        movw r0, #0x7
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3e8
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_give
        addw sp, sp, #20
        str r0, [r7, #-8]
        movw r0, #0x8
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x40
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_give
        addw sp, sp, #20
        str r0, [r7, #-12]
        movw r0, #:lower16:s_57
        movt r0, #:upper16:s_57
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        bl f_tm_list
        movw r0, #:lower16:s_58
        movt r0, #:upper16:s_58
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xa
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_whose
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_59
        movt r0, #:upper16:s_59
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x9
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_hand
        addw sp, sp, #8
        ldr r0, [r7, #-12]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_whose
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_60
        movt r0, #:upper16:s_60
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_61
        movt r0, #:upper16:s_61
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x7
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_free
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x2
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x3
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_give
        addw sp, sp, #20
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
        b.w L261
        movw r0, #:lower16:s_62
        movt r0, #:upper16:s_62
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L262
L261:
        movw r0, #:lower16:s_63
        movt r0, #:upper16:s_63
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
L262:
        movw r0, #:lower16:s_64
        movt r0, #:upper16:s_64
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r0, #0x7
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_end_call
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_65
        movt r0, #:upper16:s_65
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_66
        movt r0, #:upper16:s_66
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        ldr r0, [r7, #-8]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_find
        addw sp, sp, #4
        str r0, [r7, #-16]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        ldr r0, [r7, #-16]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        ldr r0, [r0, #0]
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x4
        ldr r1, [sp, #0]
        addw sp, sp, #4
        sub.w r0, r1, r0
        str r0, [r7, #-20]
        bl f_tm_largest
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_inside
        addw sp, sp, #4
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x28
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-24]
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        bl f_tm_check
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_67
        movt r0, #:upper16:s_67
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        ldr r0, [r7, #-20]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x5d4e
        ldr r1, [sp, #0]
        addw sp, sp, #4
        str r0, [r1, #0]
        ldr r0, [r7, #-24]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0xe5
        ldr r1, [sp, #0]
        addw sp, sp, #4
        strb r0, [r1]
        movw r0, #0x7
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_leave
        addw sp, sp, #4
        movw r0, #0x9
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_leave
        addw sp, sp, #4
        movw r0, #:lower16:s_68
        movt r0, #:upper16:s_68
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        bl f_tm_check
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_69
        movt r0, #:upper16:s_69
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        bl f_tm_list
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
L263:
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
        b.w L265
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
        movw r0, #:lower16:s_70
        movt r0, #:upper16:s_70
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
L264:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L263
L265:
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
        movw r0, #:lower16:s_71
        movt r0, #:upper16:s_71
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
L266:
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
        b.w L268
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
        b.w L271
        ldr r0, [r7, #-8]
        ldr r0, [r0, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_72
        movt r0, #:upper16:s_72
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
L271:
        cmp r0, #0
        bne . + 6
        b.w L269
        movw r0, #:lower16:s_70
        movt r0, #:upper16:s_70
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
        movw r0, #:lower16:s_73
        movt r0, #:upper16:s_73
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_run
        addw sp, sp, #8
L269:
L267:
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L266
L268:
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
L272:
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
        b.w L274
        b.w L272
L274:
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
        b.w L276
        b.w L273
L276:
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
        b.w L280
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
L280:
        cmp r0, #0
        bne . + 6
        b.w L278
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
        b.w L281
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
L281:
        b.w L272
L278:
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
        b.w L285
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
L285:
        cmp r0, #0
        bne . + 6
        b.w L283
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
L283:
        b.w L272
L273:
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
L286:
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
        b.w L288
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
L288:
        cmp r0, #0
        bne . + 6
        b.w L287
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L286
L287:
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
        b.w L289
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
L291:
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
        b.w L292
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L291
L292:
L289:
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
        b.w L293
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L293:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_74
        movt r0, #:upper16:s_74
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L295
        movw r0, #:lower16:s_75
        movt r0, #:upper16:s_75
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_76
        movt r0, #:upper16:s_76
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_77
        movt r0, #:upper16:s_77
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_78
        movt r0, #:upper16:s_78
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_79
        movt r0, #:upper16:s_79
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_80
        movt r0, #:upper16:s_80
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_81
        movt r0, #:upper16:s_81
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_82
        movt r0, #:upper16:s_82
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_83
        movt r0, #:upper16:s_83
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_84
        movt r0, #:upper16:s_84
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_85
        movt r0, #:upper16:s_85
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_86
        movt r0, #:upper16:s_86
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
L295:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_87
        movt r0, #:upper16:s_87
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L297
        bl f_listing
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L297:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_88
        movt r0, #:upper16:s_88
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L299
        bl f_selftest
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L299:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_89
        movt r0, #:upper16:s_89
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L301
        movw r0, #0x0
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L301:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_90
        movt r0, #:upper16:s_90
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L303
        bl f_room
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L303:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_91
        movt r0, #:upper16:s_91
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L305
        bl f_load
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L305:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_92
        movt r0, #:upper16:s_92
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L307
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_drop
        addw sp, sp, #4
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L307:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_93
        movt r0, #:upper16:s_93
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L309
        bl f_tm_list
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L309:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_94
        movt r0, #:upper16:s_94
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L311
        bl f_tm_check
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_95
        movt r0, #:upper16:s_95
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
L311:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_96
        movt r0, #:upper16:s_96
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L313
        bl f_trial
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L313:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_97
        movt r0, #:upper16:s_97
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        beq . + 6
        b.w L317
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_98
        movt r0, #:upper16:s_98
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
L317:
        cmp r0, #0
        bne . + 6
        b.w L315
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
        b.w L318
        movw r0, #:lower16:s_53
        movt r0, #:upper16:s_53
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L319
L318:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_98
        movt r0, #:upper16:s_98
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L320
        movw r0, #:lower16:s_99
        movt r0, #:upper16:s_99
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
        movw r0, #:lower16:s_100
        movt r0, #:upper16:s_100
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
        movw r0, #:lower16:s_101
        movt r0, #:upper16:s_101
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
        b.w L321
L320:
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
        b.w L322
        movw r0, #:lower16:s_102
        movt r0, #:upper16:s_102
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        b.w L323
L322:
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
L323:
L321:
L319:
        movw r0, #0x1
        mov sp, r7
        ldr r7, [sp, #0]
        ldr r2, [sp, #4]
        mov lr, r2
        addw sp, sp, #8
        bx lr
L315:
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        str r0, [r7, #-8]
        movw r0, #:lower16:b_LINE
        movt r0, #:upper16:b_LINE
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_103
        movt r0, #:upper16:s_103
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_same
        addw sp, sp, #8
        cmp r0, #0
        bne . + 6
        b.w L324
        ldr r0, [r7, #-4]
        str r0, [r7, #-8]
L326:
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
        b.w L328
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
L328:
        cmp r0, #0
        bne . + 6
        b.w L327
        ldr r0, [r7, #-4]
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x1
        ldr r1, [sp, #0]
        addw sp, sp, #4
        add.w r0, r1, r0
        str r0, [r7, #-4]
        b.w L326
L327:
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
        b.w L329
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
L329:
L324:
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
        b.w L331
        movw r0, #:lower16:s_104
        movt r0, #:upper16:s_104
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
L331:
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
        movw r0, #:lower16:s_105
        movt r0, #:upper16:s_105
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_106
        movt r0, #:upper16:s_106
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_107
        movt r0, #:upper16:s_107
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_108
        movt r0, #:upper16:s_108
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_109
        movt r0, #:upper16:s_109
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_106
        movt r0, #:upper16:s_106
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_110
        movt r0, #:upper16:s_110
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_111
        movt r0, #:upper16:s_111
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x0
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_put
        addw sp, sp, #20
        movw r0, #:lower16:s_112
        movt r0, #:upper16:s_112
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_114
        movt r0, #:upper16:s_114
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
        movw r0, #:lower16:s_115
        movt r0, #:upper16:s_115
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_116
        movt r0, #:upper16:s_116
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
        movw r0, #:lower16:s_117
        movt r0, #:upper16:s_117
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_118
        movt r0, #:upper16:s_118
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
        movw r0, #:lower16:s_119
        movt r0, #:upper16:s_119
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_120
        movt r0, #:upper16:s_120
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
        movw r0, #:lower16:s_121
        movt r0, #:upper16:s_121
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_122
        movt r0, #:upper16:s_122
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
        movw r0, #:lower16:s_123
        movt r0, #:upper16:s_123
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_124
        movt r0, #:upper16:s_124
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
        movw r0, #:lower16:s_125
        movt r0, #:upper16:s_125
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_126
        movt r0, #:upper16:s_126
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
        movw r0, #:lower16:s_72
        movt r0, #:upper16:s_72
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_113
        movt r0, #:upper16:s_113
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #:lower16:s_127
        movt r0, #:upper16:s_127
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
        movw r0, #:lower16:b_SLOTS
        movt r0, #:upper16:b_SLOTS
        subw sp, sp, #4
        str r0, [sp, #0]
        movw r0, #0x8000
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_tm_start
        addw sp, sp, #8
        movw r0, #:lower16:s_128
        movt r0, #:upper16:s_128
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
        movw r0, #:lower16:s_129
        movt r0, #:upper16:s_129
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
        movw r0, #:lower16:s_130
        movt r0, #:upper16:s_130
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        movw r0, #:lower16:s_131
        movt r0, #:upper16:s_131
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_puts
        addw sp, sp, #4
        movw r2, #:lower16:g_TM_BYTES
        movt r2, #:upper16:g_TM_BYTES
        ldr r0, [r2, #0]
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_putn
        addw sp, sp, #4
        movw r0, #:lower16:s_132
        movt r0, #:upper16:s_132
        subw sp, sp, #4
        str r0, [sp, #0]
        bl f_say
        addw sp, sp, #4
        bl f_selftest
L333:
        movw r0, #:lower16:s_133
        movt r0, #:upper16:s_133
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
        b.w L335
        b.w L334
L335:
        b.w L333
L334:
        movw r0, #:lower16:s_134
        movt r0, #:upper16:s_134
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
b_SLOTS: .skip 32768
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 16384
boot_stack_top: .skip 0
