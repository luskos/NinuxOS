# Seed.asmo for ARM64
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        adr x28, boot_stack_top
        bl f___start
halted:
        wfi
        b halted
f___start:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        bl f_main
        b halted
f___putc:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
L1:
        movz x0, #0x18, lsl #0
        movk x0, #0x900, lsl #16
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L2
        b L1
L2:
        movz x0, #0x900, lsl #16
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f___getc:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        movz x0, #0x18, lsl #0
        movk x0, #0x900, lsl #16
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L3
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L3:
        movz x0, #0x900, lsl #16
        ldrb w0, [x0]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_puts:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
L5:
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L6
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        str x0, [x29, #16]
        b L5
L6:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_nl:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        movz x0, #0xd, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_say:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_nl
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_putn:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L7
        movz x0, #0x2d, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldr x0, [x29, #16]
        neg x0, x0
        str x0, [x29, #16]
L7:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L9
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
L9:
        movz x0, #0x30, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x10, x1, x0
        msub x0, x10, x0, x1
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_same:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
L11:
        ldr x0, [x29, #24]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L13
        ldr x0, [x29, #24]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L13:
        cbz x0, L12
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        str x0, [x29, #24]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        str x0, [x29, #16]
        b L11
L12:
        ldr x0, [x29, #24]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_length:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
L14:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L15
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L14
L15:
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_pad:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_length
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldr x0, [x29, #16]
        stur x0, [x29, #-16]
L16:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L18
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
L17:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L16
L18:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_put:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L19
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L19:
        adr x0, b_CAB
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        adr x9, g_COUNT
        str x0, [x9, #0]
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_find:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #24
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L21:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L23
        adr x0, b_CAB
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L24
        ldur x0, [x29, #-16]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L24:
L22:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L21
L23:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_run:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L26
        ldr x0, [x29, #24]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_1
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L26:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        blr x0
        add x28, x28, #8
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_hello:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        adr x0, s_2
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_3
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_primes:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #32
        adr x0, s_4
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x64, lsl #0
        stur x0, [x29, #-32]
L28:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L30
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-16]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-24]
L31:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
        cbz x0, L32
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x10, x1, x0
        msub x0, x10, x0, x1
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L33
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        b L32
L33:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L31
L32:
        ldur x0, [x29, #-24]
        cbz x0, L35
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
L35:
L29:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L28
L30:
        bl f_nl
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_fib:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #40
        adr x0, s_5
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-16]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        movz x0, #0x17, lsl #0
        stur x0, [x29, #-40]
L37:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L39
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-16]
        stur x0, [x29, #-8]
        ldur x0, [x29, #-32]
        stur x0, [x29, #-16]
L38:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L37
L39:
        bl f_nl
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_total:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #24
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-16]
        movz x0, #0x65, lsl #0
        stur x0, [x29, #-24]
L40:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L42
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L41:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L40
L42:
        adr x0, s_6
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        bl f_nl
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_move:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L43
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L43:
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_move
        add x28, x28, #32
        adr x9, g_MOVES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        adr x9, g_MOVES
        str x0, [x9, #0]
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_move
        add x28, x28, #32
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_hanoi:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        movz x0, #0x0, lsl #0
        adr x9, g_MOVES
        str x0, [x9, #0]
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_move
        add x28, x28, #32
        adr x0, s_7
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x9, g_MOVES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_sort:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #56
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L45
        adr x0, s_9
        str x0, [x29, #16]
L45:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_length
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L47
        movz x0, #0x1f, lsl #0
        stur x0, [x29, #-8]
L47:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-40]
L49:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L51
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L50:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L49
L51:
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-48]
L52:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L54
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-56]
L55:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L57
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L58
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        stur x0, [x29, #-32]
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L58:
L56:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L55
L57:
L53:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L52
L54:
        adr x0, s_10
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_11
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_bits:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #32
        movz x0, #0x7, lsl #0
        stur x0, [x29, #-8]
        mov x0, #-6
        stur x0, [x29, #-16]
        movz x0, #0xc, lsl #0
        stur x0, [x29, #-24]
        movz x0, #0x7530, lsl #0
        stur x0, [x29, #-32]
        adr x0, s_12
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_13
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_14
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        lsl x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_15
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x9, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        asr x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_17
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x10, x1, x0
        msub x0, x10, x0, x1
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_18
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_19
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        mvn x0, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_3
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_echo:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_free_place:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        adr x0, b_SLOTS
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_USED
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xf, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        mov x0, #-16
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_room:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        movz x0, #0x4, lsl #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x100, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L60
        adr x0, s_20
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L60:
        adr x0, s_21
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_free_place
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, b_SLOTS
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #16
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_free_place
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_23
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_hexin:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #32
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
L62:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L63
        bl f___getc
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L64
        b L62
L64:
        mov x0, #-1
        stur x0, [x29, #-32]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x30, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L68
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x39, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L68:
        cbz x0, L66
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x30, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L67
L66:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x61, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L71
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x66, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L71:
        cbz x0, L69
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x57, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L70
L69:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x41, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L74
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x46, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L74:
        cbz x0, L72
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x37, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L73
L72:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L75
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L75:
L73:
L70:
L67:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L77
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
L77:
        b L62
L63:
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_load:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #56
        movz x0, #0x4, lsl #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x100, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L79
        bl f_room
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L79:
        bl f_free_place
        stur x0, [x29, #-8]
        movz x0, #0x48, lsl #0
        stur x0, [x29, #-16]
        adr x0, s_24
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
L81:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L82
        bl f_hexin
        stur x0, [x29, #-56]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L83
        adr x0, s_25
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L83:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L81
L82:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-32]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-40]
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4d, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x53, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x41, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L85:
        stur x0, [x29, #-48]
        ldur x0, [x29, #-48]
        cbz x0, L86
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L86
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L86
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L86
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_SLOTS
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #16
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
        cbz x0, L86
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L86:
        stur x0, [x29, #-48]
L87:
        bl f_hexin
        stur x0, [x29, #-56]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L89
        b L88
L89:
        ldur x0, [x29, #-48]
        cbz x0, L93
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L93:
        cbz x0, L91
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L91:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L87
L88:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L96
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L96:
        cbz x0, L94
        adr x0, s_26
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L94:
L97:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L98
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L97
L98:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x30, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x38, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_SLOTS
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        adr x9, g_USED
        str x0, [x9, #0]
        adr x0, s_27
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_28
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_29
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_listing:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #24
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L99:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L101
        adr x0, b_CAB
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        adr x0, s_30
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_pad
        add x28, x28, #16
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_pad
        add x28, x28, #16
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
L100:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L99
L101:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_selftest:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #24
        adr x0, s_31
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L102:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L104
        adr x0, b_CAB
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L107
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_32
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L107:
        cbz x0, L105
        adr x0, s_30
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_pad
        add x28, x28, #16
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_33
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_run
        add x28, x28, #16
L105:
L103:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L102
L104:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_readline:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
L108:
        bl f___getc
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L110
        b L108
L110:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L112
        b L109
L112:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L116
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L116:
        cbz x0, L114
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L117
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-8]
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
L117:
        b L108
L114:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L121
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L121:
        cbz x0, L119
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
L119:
        b L108
L109:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        bl f_nl
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_command:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #24
        adr x0, b_LINE
        stur x0, [x29, #-8]
L122:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L124
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L124:
        cbz x0, L123
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L122
L123:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L125
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L127:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L128
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L127
L128:
L125:
        adr x0, b_LINE
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L129
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L129:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_34
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L131
        adr x0, s_35
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_36
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_37
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_38
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_39
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_40
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_41
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_42
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L131:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_43
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L133
        bl f_listing
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L133:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_44
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L135
        bl f_selftest
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L135:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_45
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L137
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L137:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_46
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L139
        bl f_room
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L139:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_47
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L141
        bl f_load
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L141:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_48
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbnz x0, L145
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_49
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
L145:
        cbz x0, L143
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_find
        add x28, x28, #8
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L146
        adr x0, s_50
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L147
L146:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_49
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L148
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_52
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_53
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L149
L148:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L150
        adr x0, s_54
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L151
L150:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
L151:
L149:
L147:
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L143:
        adr x0, b_LINE
        stur x0, [x29, #-16]
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_55
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L152
        ldur x0, [x29, #-8]
        stur x0, [x29, #-16]
L154:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L156
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L156:
        cbz x0, L155
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L154
L155:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L157
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L157:
L152:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_find
        add x28, x28, #8
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L159
        adr x0, s_56
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L159:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_run
        add x28, x28, #16
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_main:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        adr x0, s_57
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_58
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_59
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_60
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_61
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_58
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_62
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_63
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_64
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_66
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_hello
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_67
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_68
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_primes
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_69
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_70
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_fib
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_71
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_72
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_total
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_73
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_74
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_hanoi
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_75
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_76
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_sort
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_77
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_78
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_bits
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_32
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_79
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, f_echo
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        bl f_nl
        adr x0, s_80
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_81
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_82
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_selftest
L161:
        adr x0, s_83
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_readline
        bl f_command
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L163
        b L162
L163:
        b L161
L162:
        adr x0, s_84
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b halted
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
        .balign 8
s_0:
        .ascii "ARM64"; .byte 0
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
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
