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
f_puts:
        sub x28, x28, #16
        mov x9, x30
        str x9, [x28, #8]
        str x29, [x28, #0]
        mov x29, x28
L141:
        ldr x0, [x29, #16]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L142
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
        b L141
L142:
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
        cbz x0, L143
        movz x0, #0x2d, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
        ldr x0, [x29, #16]
        neg x0, x0
        str x0, [x29, #16]
L143:
        ldr x0, [x29, #16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xa, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L145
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
L145:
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
L147:
        ldr x0, [x29, #24]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L149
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
L149:
        cbz x0, L148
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
        b L147
L148:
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
L150:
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
        cbz x0, L151
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L150
L151:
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
L152:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L154
        movz x0, #0x20, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f___putc
        add x28, x28, #8
L153:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L152
L154:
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
        cbz x0, L155
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L155:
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
L157:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L159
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
        cbz x0, L160
        ldur x0, [x29, #-16]
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L160:
L158:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L157
L159:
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
        cbz x0, L162
        ldr x0, [x29, #24]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_24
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
L162:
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
        adr x0, s_25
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
        adr x0, s_26
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-8]
        movz x0, #0x64, lsl #0
        stur x0, [x29, #-32]
L164:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-32]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L166
        movz x0, #0x2, lsl #0
        stur x0, [x29, #-16]
        movz x0, #0x1, lsl #0
        stur x0, [x29, #-24]
L167:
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
        cbz x0, L168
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
        cbz x0, L169
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-24]
        b L168
L169:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L167
L168:
        ldur x0, [x29, #-24]
        cbz x0, L171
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
L171:
L165:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L164
L166:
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
        adr x0, s_27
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
L173:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L175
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
L174:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L173
L175:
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
L176:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L178
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-16]
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
L177:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L176
L178:
        adr x0, s_28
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
        cbz x0, L179
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L179:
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
        adr x0, s_29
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
        adr x0, s_30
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
        cbz x0, L181
        adr x0, s_31
        str x0, [x29, #16]
L181:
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
        cbz x0, L183
        movz x0, #0x1f, lsl #0
        stur x0, [x29, #-8]
L183:
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-40]
L185:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L187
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
L186:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L185
L187:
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
L188:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-48]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L190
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
L191:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-56]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L193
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
        cbz x0, L194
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
L194:
L192:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-24]
        b L191
L193:
L189:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L188
L190:
        adr x0, s_32
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, b_WORK
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_33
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
        adr x0, s_34
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        movz x0, #0x40, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_35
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
        adr x0, s_36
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
        adr x0, s_37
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
        adr x0, s_38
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
        adr x0, s_39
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
        adr x0, s_40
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
        adr x0, s_41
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
        cbz x0, L196
        adr x0, s_42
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
L196:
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
        cbz x0, L198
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
        cbz x0, L200
        adr x9, g_OWNER
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_may
        add x28, x28, #8
        stur x0, [x29, #-16]
L200:
L198:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x40, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L202
        adr x0, s_43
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
L202:
        adr x0, s_44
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
        adr x0, s_45
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_46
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
L204:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L205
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
        cbz x0, L206
        b L204
L206:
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
        cbz x0, L210
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x39, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L210:
        cbz x0, L208
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x30, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L209
L208:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x61, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L213
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x66, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L213:
        cbz x0, L211
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x57, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L212
L211:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x41, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L216
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x46, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, le
L216:
        cbz x0, L214
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x37, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        sub x0, x1, x0
        stur x0, [x29, #-32]
        b L215
L214:
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L217
        mov x0, #-1
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L217:
L215:
L212:
L209:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L219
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
L219:
        b L204
L205:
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
        cbz x0, L221
        bl f_room
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L221:
        movz x0, #0x48, lsl #0
        stur x0, [x29, #-8]
        adr x0, s_47
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-16]
L223:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L224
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
        cbz x0, L225
        adr x0, s_48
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
L225:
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
        b L223
L224:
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
        cbz x0, L227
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
        cbz x0, L227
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
        cbz x0, L227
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
L227:
        stur x0, [x29, #-40]
        ldur x0, [x29, #-40]
        cbz x0, L228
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
        cbz x0, L228
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-8]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L228
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L228
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x10, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L228:
        stur x0, [x29, #-40]
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-48]
        ldur x0, [x29, #-40]
        cbz x0, L229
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
L229:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L231
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-64]
        ldur x0, [x29, #-8]
        stur x0, [x29, #-72]
L233:
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-72]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L235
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
L234:
        ldur x0, [x29, #-64]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-64]
        b L233
L235:
L231:
L236:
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
        cbz x0, L238
        b L237
L238:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L242
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L242:
        cbz x0, L240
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
L240:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-16]
        b L236
L237:
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L245
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L245:
        cbz x0, L243
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L246
        ldur x0, [x29, #-48]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_tm_take
        add x28, x28, #8
L246:
        adr x0, s_49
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
L243:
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
        adr x0, s_50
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
        adr x0, s_51
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        ldur x0, [x29, #-24]
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_52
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
        cbz x0, L248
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
L248:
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
        cbz x0, L250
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
L250:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x2, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L252
        adr x0, s_54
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
L252:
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
L254:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L255
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-32]
        movz x0, #0x5, lsl #0
        stur x0, [x29, #-40]
L256:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-40]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L258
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
L257:
        ldur x0, [x29, #-32]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-32]
        b L256
L258:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x28, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L254
L255:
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
        adr x0, s_55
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
        cbz x0, L259
        adr x0, s_56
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
L259:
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
        adr x0, s_57
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_tm_list
        adr x0, s_58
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
        adr x0, s_59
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
        adr x0, s_60
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_61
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
        cbz x0, L261
        adr x0, s_62
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L262
L261:
        adr x0, s_63
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
L262:
        adr x0, s_64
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
        adr x0, s_65
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_66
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
        adr x0, s_67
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
        adr x0, s_68
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_69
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
L263:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L265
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
        adr x0, s_70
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
L264:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L263
L265:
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
        adr x0, s_71
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        movz x0, #0x0, lsl #0
        stur x0, [x29, #-8]
        adr x9, g_COUNT
        ldr x0, [x9, #0]
        stur x0, [x29, #-24]
L266:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        ldur x0, [x29, #-24]
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
        cbz x0, L268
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
        cbz x0, L271
        ldur x0, [x29, #-16]
        ldr x0, [x0, #0]
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_72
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
L271:
        cbz x0, L269
        adr x0, s_70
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
        adr x0, s_73
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_run
        add x28, x28, #16
L269:
L267:
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L266
L268:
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
L272:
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
        cbz x0, L274
        b L272
L274:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0xd, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L276
        b L273
L276:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x8, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbnz x0, L280
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x7f, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
L280:
        cbz x0, L278
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, gt
        cbz x0, L281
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
L281:
        b L272
L278:
        ldur x0, [x29, #-16]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ge
        cbz x0, L285
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x4e, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, lt
L285:
        cbz x0, L283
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
L283:
        b L272
L273:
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
L286:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L288
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L288:
        cbz x0, L287
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L286
L287:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L289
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
L291:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L292
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L291
L292:
L289:
        adr x0, b_LINE
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L293
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L293:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_74
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L295
        adr x0, s_75
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_76
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_77
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_78
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_79
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_80
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_81
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_82
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_83
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_84
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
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
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L295:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_87
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L297
        bl f_listing
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L297:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_88
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L299
        bl f_selftest
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L299:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_89
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L301
        movz x0, #0x0, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L301:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_90
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L303
        bl f_room
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L303:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_91
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L305
        bl f_load
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L305:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_92
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L307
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
L307:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_93
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L309
        bl f_tm_list
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L309:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_94
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L311
        bl f_tm_check
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_putn
        add x28, x28, #8
        adr x0, s_95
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
L311:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_96
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L313
        bl f_trial
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L313:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_97
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbnz x0, L317
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_98
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
L317:
        cbz x0, L315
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
        cbz x0, L318
        adr x0, s_53
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L319
L318:
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_98
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L320
        adr x0, s_99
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
        adr x0, s_100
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
        adr x0, s_101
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
        b L321
L320:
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
        cbz x0, L322
        adr x0, s_102
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        b L323
L322:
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
L323:
L321:
L319:
        movz x0, #0x1, lsl #0
        mov x28, x29
        ldr x29, [x28, #0]
        ldr x9, [x28, #8]
        mov x30, x9
        add x28, x28, #16
        ret
L315:
        adr x0, b_LINE
        stur x0, [x29, #-16]
        adr x0, b_LINE
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_103
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_same
        add x28, x28, #16
        cbz x0, L324
        ldur x0, [x29, #-8]
        stur x0, [x29, #-16]
L326:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
        cbz x0, L328
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, ne
L328:
        cbz x0, L327
        ldur x0, [x29, #-8]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x1, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        add x0, x1, x0
        stur x0, [x29, #-8]
        b L326
L327:
        ldur x0, [x29, #-8]
        ldrb w0, [x0]
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x20, lsl #0
        ldr x1, [x28, #0]
        add x28, x28, #8
        cmp x1, x0
        cset x0, eq
        cbz x0, L329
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
L329:
L324:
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
        cbz x0, L331
        adr x0, s_104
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
L331:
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
        adr x0, s_105
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_106
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_107
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_108
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_109
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_106
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_110
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_111
        sub x28, x28, #8
        str x0, [x28, #0]
        movz x0, #0x0, lsl #0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_put
        add x28, x28, #40
        adr x0, s_112
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_114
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
        adr x0, s_115
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_116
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
        adr x0, s_117
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_118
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
        adr x0, s_119
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_120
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
        adr x0, s_121
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_122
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
        adr x0, s_123
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_124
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
        adr x0, s_125
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_126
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
        adr x0, s_72
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_113
        sub x28, x28, #8
        str x0, [x28, #0]
        adr x0, s_127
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
        adr x0, s_128
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_puts
        add x28, x28, #8
        adr x0, s_0
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_129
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
        adr x0, s_130
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        adr x0, s_131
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
        adr x0, s_132
        sub x28, x28, #8
        str x0, [x28, #0]
        bl f_say
        add x28, x28, #8
        bl f_selftest
L333:
        adr x0, s_133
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
        cbz x0, L335
        b L334
L335:
        b L333
L334:
        adr x0, s_134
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
b_CAB: .skip 640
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
