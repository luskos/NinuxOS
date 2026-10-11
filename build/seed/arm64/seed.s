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
        movz x0, #0x2, lsl #0
        adr x9, g_OWNER
        str x0, [x9, #0]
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
f_tm_puts:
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
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_tm_putn:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L7
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
L7:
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
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_tm_nl:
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
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
f_tm_head:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        movz x0, #0x30, lsl #0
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
f_tm_seal:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5b4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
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
f_tm_write:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5b4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldr x0, [x29, #48]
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
        ldr x0, [x29, #48]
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
        ldr x0, [x29, #48]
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
        ldr x0, [x29, #48]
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
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5d4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldr x0, [x29, #48]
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
f_tm_fill:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        ldr x0, [x29, #24]
        stur x0, [x29, #-16]
L9:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L11
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L10:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L9
L11:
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
f_tm_start:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #24]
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
        adr x9, g_TM_FROM
        str x0, [x9, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        mov x0, #-16
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        adr x9, g_TM_BYTES
        str x0, [x9, #0]
        movz x0, #0x0, lsl #0
        adr x9, g_TM_FAULTS
        str x0, [x9, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x100, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L12
        movz x0, #0x0, lsl #0
        adr x9, g_TM_BYTES
        str x0, [x9, #0]
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L12:
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe5, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_fill
        add x28, x28, #24
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_write
        add x28, x28, #40
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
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
f_tm_inside:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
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
f_tm_holds:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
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
f_tm_sound:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-8]
        ldr x0, [x29, #16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5b4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L16
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L16:
        cbz x0, L14
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L14:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L19
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
L19:
        cbz x0, L17
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L17:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L20
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5d4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L20:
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
f_tm_next:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_sound
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L23
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L23:
        cbz x0, L21
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L21:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        str x0, [x29, #16]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L24
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L24:
        ldr x0, [x29, #16]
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
f_tm_find:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L26
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L26:
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-8]
L28:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L29
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L32
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L32:
        cbz x0, L30
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L30:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-8]
        b L28
L29:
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
f_tm_free:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-16]
L33:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L35
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L35:
        cbz x0, L34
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
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L36
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L36:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-16]
        b L33
L34:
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
f_tm_largest:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-16]
L38:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L40
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L40:
        cbz x0, L39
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
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L43
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L44
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
L44:
L43:
        cbz x0, L41
        ldur x0, [x29, #-16]
        stur x0, [x29, #-8]
L41:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-16]
        b L38
L39:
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
f_tm_may:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        bl f_tm_free
        stur x0, [x29, #-8]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L45
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L45:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1000, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L47
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L47:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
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
f_tm_give:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #64
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L51
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L51
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L51
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_may
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
L51:
        cbz x0, L49
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L49:
        bl f_tm_head
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
        stur x0, [x29, #-8]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-16]
L52:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L53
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
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L56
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
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L56
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L57
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L57:
L56:
        cbz x0, L54
        b L53
L54:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-16]
        b L52
L53:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L58
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L58:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L60
        ldur x0, [x29, #-24]
        stur x0, [x29, #-8]
L60:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        stur x0, [x29, #-32]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-40]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-48]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-56]
        ldur x0, [x29, #-40]
        stur x0, [x29, #-64]
L62:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L64
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L65
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-48]
L65:
L63:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-56]
        b L62
L64:
        ldur x0, [x29, #-48]
        cbz x0, L67
        adr x9, g_TM_FAULTS
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        adr x9, g_TM_FAULTS
        str x0, [x9, #0]
        adr x0, s_1
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
L67:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L69
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_write
        add x28, x28, #40
L69:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_write
        add x28, x28, #40
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_head
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_fill
        add x28, x28, #24
        ldur x0, [x29, #-32]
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
f_tm_take:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #40
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L73
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L73
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
L73:
        cbz x0, L71
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L71:
        ldur x0, [x29, #-8]
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-24]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L76
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
        cbz x0, L76
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_sound
        add x28, x28, #8
L76:
        cbz x0, L74
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
L74:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L79
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5d4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L79:
        cbz x0, L77
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L82
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_sound
        add x28, x28, #8
        cbz x0, L82
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
L82:
        cbz x0, L80
        ldur x0, [x29, #-40]
        stur x0, [x29, #-16]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
L80:
L77:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe5, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_fill
        add x28, x28, #24
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_write
        add x28, x28, #40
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
f_tm_hand:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L85
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
        cbnz x0, L85
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L85:
        cbz x0, L83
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
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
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
f_tm_lock:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L88
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L88
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L88:
        cbz x0, L86
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L86:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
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
f_tm_whose:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L89
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L89:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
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
f_tm_off:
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
L91:
        ldur x0, [x29, #-16]
        cbz x0, L93
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L93:
        cbz x0, L92
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L94:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L95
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
        ldr x0, [x29, #24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L98
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L99
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L99:
L98:
        cbz x0, L96
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_take
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-16]
        b L95
L96:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-24]
        b L94
L95:
        b L91
L92:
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
f_tm_leave:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L100
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L100:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_off
        add x28, x28, #16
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
f_tm_end_call:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L102
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L102:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_off
        add x28, x28, #16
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
f_tm_list:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L104
        adr x0, s_2
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L104:
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-8]
L106:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L107
        adr x0, s_3
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
        adr x0, s_4
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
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
        bl f_tm_putn
        add x28, x28, #8
        adr x0, s_5
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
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
        cbz x0, L108
        adr x0, s_6
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        b L109
L108:
        adr x0, s_7
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L110
        adr x0, s_8
        b L111
L110:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L112
        adr x0, s_9
        b L113
L112:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L114
        adr x0, s_10
        b L115
L114:
        adr x0, s_11
L115:
L113:
L111:
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L116
        adr x0, s_12
        b L117
L116:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L118
        adr x0, s_13
        b L119
L118:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L120
        adr x0, s_14
        b L121
L120:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L122
        adr x0, s_15
        b L123
L122:
        adr x0, s_16
L123:
L121:
L119:
L117:
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
L109:
        bl f_tm_nl
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-8]
        b L106
L107:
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
f_tm_check:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #64
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L124:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L126
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L126:
        cbz x0, L125
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-32]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_sound
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L127
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        adr x0, s_17
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
        ldur x0, [x29, #-24]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5b4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L131
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_seal
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L131:
        cbz x0, L129
        adr x0, s_18
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
        ldur x0, [x29, #-8]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L129:
        adr x0, s_19
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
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
        bl f_tm_putn
        add x28, x28, #8
        adr x0, s_20
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
        b L128
L127:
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
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L132
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        stur x0, [x29, #-40]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        stur x0, [x29, #-48]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-56]
        ldur x0, [x29, #-48]
        stur x0, [x29, #-64]
L134:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L136
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L137
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        adr x0, s_21
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_FROM
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
        b L136
L137:
L135:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-56]
        b L134
L136:
L132:
L128:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_next
        add x28, x28, #8
        stur x0, [x29, #-24]
        b L124
L125:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L139
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        adr x0, s_23
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        bl f_tm_nl
L139:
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
f_vt_at:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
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
f_vt_new:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L141
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L141:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7b56, lsl #0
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
        ldr x0, [x29, #16]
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
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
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
f_vt_set:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #8
        ldr x0, [x29, #48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #40]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #32]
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
        ldr x0, [x29, #24]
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
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldr x0, [x29, #40]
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
f_vt_put:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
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
f_vt_get:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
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
f_vt_row:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L145
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L145:
        cbz x0, L143
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L143:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L148
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L148:
        cbz x0, L146
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L146:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sdiv x0, x1, x0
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
f_vt_check:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #80
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L151
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L151
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbnz x0, L151
        ldr x0, [x29, #16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7b56, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L151:
        cbz x0, L149
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L149:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L154
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
L154:
        cbz x0, L152
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L152:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-24]
        stur x0, [x29, #-80]
L155:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-80]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L157
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        ldr x0, [x0, #0]
        stur x0, [x29, #-48]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-56]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-64]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L160
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xf, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
L160:
        cbz x0, L158
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L158:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L161
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L165
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbnz x0, L165
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbnz x0, L165
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
L165:
        cbz x0, L163
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L163:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L168
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbnz x0, L169
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
L169:
L168:
        cbz x0, L166
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L166:
L161:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xb, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L170
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_row
        add x28, x28, #24
        stur x0, [x29, #-72]
        ldur x0, [x29, #-72]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L174
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_row
        add x28, x28, #24
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L174:
        cbz x0, L172
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L172:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L177
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_row
        add x28, x28, #24
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L177:
        cbz x0, L175
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L175:
L170:
L156:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L155
L157:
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
f_vt_work:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #80
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        ldr x0, [x0, #0]
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L178
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L178:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L180
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L180:
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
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
        bl f_vt_get
        add x28, x28, #16
        stur x0, [x29, #-24]
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        stur x0, [x29, #-32]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xb, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L182
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-48]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-56]
        ldr x0, [x29, #32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_row
        add x28, x28, #24
        stur x0, [x29, #-80]
L184:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-80]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L186
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-64]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L187
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        mov x0, #-1
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        stur x0, [x29, #-64]
        b L188
L187:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-72]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xb, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L189
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        stur x0, [x29, #-64]
        b L190
L189:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xc, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L191
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        orr x0, x1, x0
        stur x0, [x29, #-64]
        b L192
L191:
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        stur x0, [x29, #-64]
L192:
L190:
L188:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L185:
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-56]
        b L184
L186:
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L182:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-40]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L193
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        and x0, x1, x0
        stur x0, [x29, #-40]
        b L194
L193:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L195
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        orr x0, x1, x0
        stur x0, [x29, #-40]
        b L196
L195:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L197
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        stur x0, [x29, #-40]
        b L198
L197:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L199
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        mov x0, #-1
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        stur x0, [x29, #-40]
        b L200
L199:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L201
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-40]
        b L202
L201:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L203
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-40]
        b L204
L203:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L205
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L207
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-40]
L207:
        b L206
L205:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-40]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L209
        ldur x0, [x29, #-32]
        stur x0, [x29, #-40]
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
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
f_vt_run:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #72
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_check
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L211
        adr x9, g_VT_REFUSED
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        adr x9, g_VT_REFUSED
        str x0, [x9, #0]
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L211:
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-16]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        ldr x0, [x29, #16]
        stur x0, [x29, #-48]
L213:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L215
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-16]
        stur x0, [x29, #-56]
L216:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L218
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_work
        add x28, x28, #24
L217:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L216
L218:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-16]
        stur x0, [x29, #-64]
L219:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L221
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L222
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L222:
L220:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L219
L221:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        ldur x0, [x29, #-16]
        stur x0, [x29, #-72]
L224:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L226
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L227
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x18, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L227:
L225:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L224
L226:
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldr x0, [x29, #24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L214:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L213
L215:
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
f_vt_name:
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
        cset x0, eq
        cbz x0, L229
        adr x0, s_24
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L229:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L231
        adr x0, s_25
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L231:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L233
        adr x0, s_26
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L233:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L235
        adr x0, s_27
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L235:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L237
        adr x0, s_28
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L237:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L239
        adr x0, s_29
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L239:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L241
        adr x0, s_30
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L241:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L243
        adr x0, s_31
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L243:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L245
        adr x0, s_32
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L245:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x9, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L247
        adr x0, s_33
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L247:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L249
        adr x0, s_34
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L249:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xb, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L251
        adr x0, s_35
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L251:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xc, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L253
        adr x0, s_36
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L253:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L255
        adr x0, s_37
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L255:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L257
        adr x0, s_38
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L257:
        adr x0, s_39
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
f_vt_list:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #40
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        stur x0, [x29, #-8]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-40]
L259:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L261
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_at
        add x28, x28, #16
        stur x0, [x29, #-24]
        ldur x0, [x29, #-24]
        ldr x0, [x0, #0]
        stur x0, [x29, #-32]
        adr x0, s_40
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_putn
        add x28, x28, #8
        adr x0, s_4
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_name
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L262
        adr x0, s_41
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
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
        bl f_tm_putn
        add x28, x28, #8
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L266
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L266
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L266:
        cbz x0, L264
        adr x0, s_42
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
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
        bl f_tm_putn
        add x28, x28, #8
L264:
L262:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xb, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L267
        adr x0, s_43
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_puts
        add x28, x28, #8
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
        bl f_tm_putn
        add x28, x28, #8
L267:
        bl f_tm_nl
L260:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L259
L261:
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
f_puts:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
L269:
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L270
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
        b L269
L270:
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
        cbz x0, L271
        movz x0, #0x2d, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldr x0, [x29, #16]
        neg x0, x0
        str x0, [x29, #16]
L271:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L273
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
L273:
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
L275:
        ldr x0, [x29, #24]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L277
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
L277:
        cbz x0, L276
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
        b L275
L276:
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
L278:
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
        cbz x0, L279
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L278
L279:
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
L280:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L282
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
L281:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L280
L282:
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
        cbz x0, L283
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L283:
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
L285:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L287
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
        cbz x0, L288
        ldur x0, [x29, #-16]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L288:
L286:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L285
L287:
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
        cbz x0, L290
        ldr x0, [x29, #24]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_44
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
L290:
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
        adr x0, s_45
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_22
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
        adr x0, s_46
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x64, lsl #0
        stur x0, [x29, #-32]
L292:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L294
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-16]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-24]
L295:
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
        cbz x0, L296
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
        cbz x0, L297
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        b L296
L297:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L295
L296:
        ldur x0, [x29, #-24]
        cbz x0, L299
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
L299:
L293:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L292
L294:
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
        adr x0, s_47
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
L301:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L303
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
L302:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L301
L303:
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
L304:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L306
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L305:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L304
L306:
        adr x0, s_48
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
        cbz x0, L307
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L307:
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
        adr x0, s_49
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
        adr x0, s_50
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
        cbz x0, L309
        adr x0, s_51
        str x0, [x29, #16]
L309:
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
        cbz x0, L311
        movz x0, #0x1f, lsl #0
        stur x0, [x29, #-8]
L311:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-40]
L313:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L315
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
L314:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L313
L315:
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
L316:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L318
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
L319:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L321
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
        cbz x0, L322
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
L322:
L320:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L319
L321:
L317:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L316
L318:
        adr x0, s_52
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_53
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
        adr x0, s_54
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_55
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
        adr x0, s_56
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
        adr x0, s_57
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
        adr x0, s_58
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
        adr x0, s_59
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
        adr x0, s_60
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
        adr x0, s_61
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
        adr x0, s_22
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
f_room:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #16
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L324
        adr x0, s_62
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
L324:
        bl f_tm_largest
        stur x0, [x29, #-8]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L326
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_holds
        add x28, x28, #8
        stur x0, [x29, #-16]
        adr x9, g_OWNER
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_may
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L328
        adr x9, g_OWNER
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_may
        add x28, x28, #8
        stur x0, [x29, #-16]
L328:
L326:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L330
        adr x0, s_63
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
L330:
        adr x0, s_64
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_66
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
L332:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L333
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
        cbz x0, L334
        b L332
L334:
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
        cbz x0, L338
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x39, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L338:
        cbz x0, L336
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x30, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L337
L336:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x61, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L341
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x66, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L341:
        cbz x0, L339
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x57, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L340
L339:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x41, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L344
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x46, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L344:
        cbz x0, L342
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x37, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L343
L342:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L345
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L345:
L343:
L340:
L337:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L347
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
L347:
        b L332
L333:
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
        sub x28, x28, #72
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L349
        bl f_room
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L349:
        movz x0, #0x48, lsl #0
        stur x0, [x29, #-8]
        adr x0, s_67
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
L351:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L352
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
        cbz x0, L353
        adr x0, s_68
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
L353:
        adr x0, b_HEADBUF
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L351
L352:
        adr x0, b_HEADBUF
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
        stur x0, [x29, #-24]
        adr x0, b_HEADBUF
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
        stur x0, [x29, #-32]
        adr x0, b_HEADBUF
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L355
        adr x0, b_HEADBUF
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
        cbz x0, L355
        adr x0, b_HEADBUF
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
        cbz x0, L355
        adr x0, b_HEADBUF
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
L355:
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        cbz x0, L356
        adr x0, b_HEADBUF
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
        cbz x0, L356
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L356
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L356
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L356:
        stur x0, [x29, #-40]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-48]
        ldur x0, [x29, #-40]
        cbz x0, L357
        adr x9, g_OWNER
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_HEADBUF
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-48]
L357:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L359
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-64]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-72]
L361:
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L363
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, b_HEADBUF
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-64]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldrb w0, [x0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L362:
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-64]
        b L361
L363:
L359:
L364:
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
        cbz x0, L366
        b L365
L366:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L370
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L370:
        cbz x0, L368
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
L368:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L364
L365:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L373
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L373:
        cbz x0, L371
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L374
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_take
        add x28, x28, #8
L374:
        adr x0, s_69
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
L371:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_lock
        add x28, x28, #8
        ldur x0, [x29, #-48]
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
        ldur x0, [x29, #-48]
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
        ldur x0, [x29, #-48]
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
        ldur x0, [x29, #-48]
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
        ldur x0, [x29, #-48]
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
        adr x9, g_OWNER
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        adr x9, g_OWNER
        str x0, [x9, #0]
        adr x0, s_70
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-48]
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
        adr x0, s_71
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_72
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
f_drop:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #40
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_find
        add x28, x28, #8
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L376
        adr x0, s_73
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
L376:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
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
        cbz x0, L378
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        stur x0, [x29, #-16]
L378:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L380
        adr x0, s_74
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
L380:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_leave
        add x28, x28, #8
        adr x0, b_CAB
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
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
        stur x0, [x29, #-24]
L382:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L383
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        movz x0, #0x5, lsl #0
        stur x0, [x29, #-40]
L384:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L386
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L385:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L384
L386:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L382
L383:
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        adr x9, g_COUNT
        str x0, [x9, #0]
        adr x0, s_75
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
f_trial:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #48
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L387
        adr x0, s_76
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
L387:
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x64, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-8]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3e8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-16]
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-24]
        adr x0, s_77
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_tm_list
        adr x0, s_78
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_79
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x9, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_hand
        add x28, x28, #16
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_whose
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_80
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_81
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_free
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L389
        adr x0, s_82
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L390
L389:
        adr x0, s_83
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
L390:
        adr x0, s_84
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_end_call
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_85
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_86
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_find
        add x28, x28, #8
        stur x0, [x29, #-32]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-40]
        bl f_tm_largest
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_inside
        add x28, x28, #8
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-48]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_87
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5d4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xe5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        strb w0, [x1]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_leave
        add x28, x28, #8
        movz x0, #0x9, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_leave
        add x28, x28, #8
        adr x0, s_88
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_89
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_tm_list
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
f_circuits:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
        sub x28, x28, #88
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L391
        adr x0, s_90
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
L391:
        adr x0, s_91
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_new
        add x28, x28, #16
        stur x0, [x29, #-8]
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_list
        add x28, x28, #8
        adr x0, s_92
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_93
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xc, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        adr x0, s_94
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_95
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_new
        add x28, x28, #16
        stur x0, [x29, #-16]
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        adr x0, s_96
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_get
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-24]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-32]
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-40]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-48]
        movz x0, #0x8, lsl #0
        stur x0, [x29, #-80]
L393:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-80]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L395
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x5, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xff, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        str x0, [x1, #0]
L394:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-48]
        b L393
L395:
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_new
        add x28, x28, #16
        stur x0, [x29, #-56]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-64]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-48]
        movz x0, #0x8, lsl #0
        stur x0, [x29, #-88]
L396:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-88]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L398
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        mul x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        ldr x1, [x28, #0]
        add x28, x28, #8
        eor x0, x1, x0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L399
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-64]
L399:
L397:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-48]
        b L396
L398:
        adr x0, s_97
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_98
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-40]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_99
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-40]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x38, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_22
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_100
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x9, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        adr x0, s_101
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L401
        adr x0, s_102
        b L402
L401:
        adr x0, s_103
L402:
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x6, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_set
        add x28, x28, #40
        adr x0, s_104
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L403
        adr x0, s_102
        b L404
L403:
        adr x0, s_103
L404:
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x3, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_give
        add x28, x28, #40
        stur x0, [x29, #-72]
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_put
        add x28, x28, #24
        adr x0, s_105
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-56]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_vt_run
        add x28, x28, #16
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L405
        adr x0, s_102
        b L406
L405:
        adr x0, s_103
L406:
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x7, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_leave
        add x28, x28, #8
        movz x0, #0x8, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_leave
        add x28, x28, #8
        adr x0, s_106
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_107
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
L407:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L409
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
        adr x0, s_40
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
L408:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L407
L409:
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
        adr x0, s_108
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L410:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L412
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
        cbz x0, L415
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_109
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
L415:
        cbz x0, L413
        adr x0, s_40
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
        adr x0, s_110
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_run
        add x28, x28, #16
L413:
L411:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L410
L412:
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
L416:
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
        cbz x0, L418
        b L416
L418:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L420
        b L417
L420:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L424
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L424:
        cbz x0, L422
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L425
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
L425:
        b L416
L422:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L429
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L429:
        cbz x0, L427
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
L427:
        b L416
L417:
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
L430:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L432
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L432:
        cbz x0, L431
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L430
L431:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L433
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
L435:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L436
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L435
L436:
L433:
        adr x0, b_LINE
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L437
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L437:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_111
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L439
        adr x0, s_112
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_114
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_115
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_116
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_117
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_118
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_119
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_120
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_121
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_122
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_123
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_124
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
L439:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_125
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L441
        bl f_listing
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L441:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_126
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L443
        bl f_selftest
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L443:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_127
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L445
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L445:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_128
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L447
        bl f_room
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L447:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_129
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L449
        bl f_load
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L449:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_130
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L451
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_drop
        add x28, x28, #8
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L451:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_131
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L453
        bl f_tm_list
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L453:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_132
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L455
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_107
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
L455:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_133
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L457
        bl f_trial
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L457:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_134
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L459
        bl f_circuits
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L459:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_135
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbnz x0, L463
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_136
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
L463:
        cbz x0, L461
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
        cbz x0, L464
        adr x0, s_73
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L465
L464:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_136
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L466
        adr x0, s_137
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
        adr x0, s_138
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
        adr x0, s_139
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
        b L467
L466:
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
        cbz x0, L468
        adr x0, s_140
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L469
L468:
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
L469:
L467:
L465:
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L461:
        adr x0, b_LINE
        stur x0, [x29, #-16]
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_141
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L470
        ldur x0, [x29, #-8]
        stur x0, [x29, #-16]
L472:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L474
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L474:
        cbz x0, L473
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L472
L473:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L475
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
L475:
L470:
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
        cbz x0, L477
        adr x0, s_142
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
L477:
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
        adr x0, s_143
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_144
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_145
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_146
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_147
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_144
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_148
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_149
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_150
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_152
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
        adr x0, s_153
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_154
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
        adr x0, s_155
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_156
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
        adr x0, s_157
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_158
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
        adr x0, s_159
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_160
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
        adr x0, s_161
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_162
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
        adr x0, s_163
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_164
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
        adr x0, s_109
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_151
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_165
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
        adr x0, b_SLOTS
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4, lsl #16
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_start
        add x28, x28, #16
        adr x0, s_166
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_167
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
        adr x0, s_168
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_169
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x9, g_TM_BYTES
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_170
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_selftest
L479:
        adr x0, s_171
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
        cbz x0, L481
        b L480
L481:
        b L479
L480:
        adr x0, s_172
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
        .ascii "constant"; .byte 0
s_25:
        .ascii "input"; .byte 0
s_26:
        .ascii "and"; .byte 0
s_27:
        .ascii "or"; .byte 0
s_28:
        .ascii "xor"; .byte 0
s_29:
        .ascii "not"; .byte 0
s_30:
        .ascii "add"; .byte 0
s_31:
        .ascii "sub"; .byte 0
s_32:
        .ascii "less"; .byte 0
s_33:
        .ascii "choose"; .byte 0
s_34:
        .ascii "latch"; .byte 0
s_35:
        .ascii "row and"; .byte 0
s_36:
        .ascii "row or"; .byte 0
s_37:
        .ascii "row xor"; .byte 0
s_38:
        .ascii "row not"; .byte 0
s_39:
        .ascii "?"; .byte 0
s_40:
        .ascii "  "; .byte 0
s_41:
        .ascii " of "; .byte 0
s_42:
        .ascii " and "; .byte 0
s_43:
        .ascii " = "; .byte 0
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_45:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_46:
        .ascii "Primes below 100:"; .byte 0
s_47:
        .ascii "Fibonacci:"; .byte 0
s_48:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_49:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_50:
        .ascii " moves."; .byte 0
s_51:
        .ascii "functional objects"; .byte 0
s_52:
        .ascii "Its letters in order: ["; .byte 0
s_53:
        .ascii "]"; .byte 0
s_54:
        .ascii "A word of this machine: "; .byte 0
s_55:
        .ascii " bits. 7 * -6 = "; .byte 0
s_56:
        .ascii ", 1 << 12 = "; .byte 0
s_57:
        .ascii ", 30000 >> 3 = "; .byte 0
s_58:
        .ascii ", 30000 // 7 = "; .byte 0
s_59:
        .ascii ", 30000 % 7 = "; .byte 0
s_60:
        .ascii ", 12 ^ 7 = "; .byte 0
s_61:
        .ascii ", ~12 = "; .byte 0
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_63:
        .ascii "Trainman has no bank to give now."; .byte 0
s_64:
        .ascii "An object that comes now is to lie at "; .byte 0
s_65:
        .ascii "; "; .byte 0
s_66:
        .ascii " bytes are free."; .byte 0
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_68:
        .ascii "That was too short to be an object."; .byte 0
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_70:
        .ascii "Taken into the cabinet: "; .byte 0
s_71:
        .ascii ", "; .byte 0
s_72:
        .ascii " bytes."; .byte 0
s_73:
        .ascii "No such object in the cabinet."; .byte 0
s_74:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_75:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_76:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_78:
        .ascii "An address inside the second is owner "; .byte 0
s_79:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_80:
        .ascii "'s."; .byte 0
s_81:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_83:
        .ascii "GIVEN - that is wrong."; .byte 0
s_84:
        .ascii "The call of owner 7 ends: "; .byte 0
s_85:
        .ascii " bank comes back."; .byte 0
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_87:
        .ascii " faults found."; .byte 0
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_89:
        .ascii " faults. The row now:"; .byte 0
s_90:
        .ascii "Vatman has no memory to drive in on this machine."; .byte 0
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"; .byte 0
s_92:
        .ascii "1 + 1 + 1: sum "; .byte 0
s_93:
        .ascii ", carry "; .byte 0
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "; .byte 0
s_95:
        .ascii ", carries "; .byte 0
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "; .byte 0
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "; .byte 0
s_98:
        .ascii " of 8 words right; the first is "; .byte 0
s_99:
        .ascii ", the last "; .byte 0
s_100:
        .ascii "Three circuits that must not run:"; .byte 0
s_101:
        .ascii "  a link that points past the row: "; .byte 0
s_102:
        .ascii "refused."; .byte 0
s_103:
        .ascii "DRIVEN - that is wrong."; .byte 0
s_104:
        .ascii "  a loop that goes through no latch: "; .byte 0
s_105:
        .ascii "  a row that is another owner's bank: "; .byte 0
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "; .byte 0
s_107:
        .ascii " faults in the row of banks."; .byte 0
s_108:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_109:
        .ascii "echo"; .byte 0
s_110:
        .byte 0
s_111:
        .ascii "help"; .byte 0
s_112:
        .ascii "list            the objects of the cabinet"; .byte 0
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_114:
        .ascii "meta NAME       its META"; .byte 0
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_116:
        .ascii "selftest        every program called"; .byte 0
s_117:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_122:
        .ascii "trainman        the conductor tried"; .byte 0
s_123:
        .ascii "vatman          the driver of circuits in memory tried"; .byte 0
s_124:
        .ascii "off             the machine stops"; .byte 0
s_125:
        .ascii "list"; .byte 0
s_126:
        .ascii "selftest"; .byte 0
s_127:
        .ascii "off"; .byte 0
s_128:
        .ascii "room"; .byte 0
s_129:
        .ascii "load"; .byte 0
s_130:
        .ascii "drop"; .byte 0
s_131:
        .ascii "banks"; .byte 0
s_132:
        .ascii "check"; .byte 0
s_133:
        .ascii "trainman"; .byte 0
s_134:
        .ascii "vatman"; .byte 0
s_135:
        .ascii "show"; .byte 0
s_136:
        .ascii "meta"; .byte 0
s_137:
        .ascii "name:"; .byte 0
s_138:
        .ascii "  type:"; .byte 0
s_139:
        .ascii "  what:"; .byte 0
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_141:
        .ascii "run"; .byte 0
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_143:
        .ascii "readme"; .byte 0
s_144:
        .ascii "text"; .byte 0
s_145:
        .ascii "what this is"; .byte 0
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_147:
        .ascii "rules"; .byte 0
s_148:
        .ascii "the rules of the system"; .byte 0
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_150:
        .ascii "hello"; .byte 0
s_151:
        .ascii "app"; .byte 0
s_152:
        .ascii "a greeting"; .byte 0
s_153:
        .ascii "primes"; .byte 0
s_154:
        .ascii "the primes below 100"; .byte 0
s_155:
        .ascii "fib"; .byte 0
s_156:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_157:
        .ascii "total"; .byte 0
s_158:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_159:
        .ascii "hanoi"; .byte 0
s_160:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_161:
        .ascii "sort"; .byte 0
s_162:
        .ascii "the letters of a text put in order"; .byte 0
s_163:
        .ascii "bits"; .byte 0
s_164:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_165:
        .ascii "what was typed, said back"; .byte 0
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_167:
        .ascii "Cabinet: "; .byte 0
s_168:
        .ascii " objects. Type 'help'."; .byte 0
s_169:
        .ascii "Trainman holds "; .byte 0
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_171:
        .ascii "ninux> "; .byte 0
s_172:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
