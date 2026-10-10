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
L60:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L62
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
        adr x0, s_20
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
L61:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L60
L62:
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
        adr x0, s_21
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L63:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L65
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
        cbz x0, L68
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_22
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
L68:
        cbz x0, L66
        adr x0, s_20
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
        adr x0, s_23
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_run
        add x28, x28, #16
L66:
L64:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L63
L65:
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
L69:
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
        cbz x0, L71
        b L69
L71:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L73
        b L70
L73:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L77
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L77:
        cbz x0, L75
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L78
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
L78:
        b L69
L75:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L82
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L82:
        cbz x0, L80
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
L80:
        b L69
L70:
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
L83:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L85
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L85:
        cbz x0, L84
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L83
L84:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L86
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
L88:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L89
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L88
L89:
L86:
        adr x0, b_LINE
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L90
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L90:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_24
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L92
        adr x0, s_25
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_26
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_27
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_28
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_29
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_30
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
L92:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_31
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L94
        bl f_listing
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L94:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_32
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L96
        bl f_selftest
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L96:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_33
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L98
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L98:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_34
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbnz x0, L102
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_35
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
L102:
        cbz x0, L100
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
        cbz x0, L103
        adr x0, s_36
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L104
L103:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_35
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L105
        adr x0, s_37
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
        adr x0, s_38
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
        adr x0, s_39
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
        b L106
L105:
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
        cbz x0, L107
        adr x0, s_40
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L108
L107:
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
L108:
L106:
L104:
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L100:
        adr x0, b_LINE
        stur x0, [x29, #-16]
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_41
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L109
        ldur x0, [x29, #-8]
        stur x0, [x29, #-16]
L111:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L113
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L113:
        cbz x0, L112
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L111
L112:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L114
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
L114:
L109:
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
        cbz x0, L116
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
L116:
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
        adr x0, s_43
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_44
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_45
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_46
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_47
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_44
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_48
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_49
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_50
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_52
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
        adr x0, s_53
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_54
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
        adr x0, s_55
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_56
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
        adr x0, s_57
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_58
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
        adr x0, s_59
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_60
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
        adr x0, s_61
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_62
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
        adr x0, s_63
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_64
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
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_65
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
        adr x0, s_66
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_67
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
        adr x0, s_68
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_selftest
L118:
        adr x0, s_69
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
        cbz x0, L120
        b L119
L120:
        b L118
L119:
        adr x0, s_70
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
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
