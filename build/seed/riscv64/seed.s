# Seed.asmo for RISC-V 64
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        la sp, boot_stack_top
        
        call f___start
halted:
        wfi
        j halted
f___start:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        call f_main
        j halted
f___putc:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
L1:
        lui a0, 0x10000
        addiw a0, a0, 5
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        and a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L2
        j L1
L2:
        lui a0, 0x10000
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f___getc:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        lui a0, 0x10000
        addiw a0, a0, 5
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        and a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L3
        li a0, -1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L3:
        lui a0, 0x10000
        lbu a0, 0(a0)
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_puts:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
L5:
        ld a0, 16(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L6
        ld a0, 16(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, 16(s0)
        j L5
L6:
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_nl:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        li a0, 13
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        li a0, 10
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_say:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        call f_nl
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_putn:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L7
        li a0, 45
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        ld a0, 16(s0)
        neg a0, a0
        sd a0, 16(s0)
L7:
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 10
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L9
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 10
        ld a1, 0(sp)
        addi sp, sp, 8
        div a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
L9:
        li a0, 48
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 10
        ld a1, 0(sp)
        addi sp, sp, 8
        rem a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_same:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
L11:
        ld a0, 24(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L13
        ld a0, 24(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        lbu a0, 0(a0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
L13:
        bnez a0, . + 8
        j L12
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, 24(s0)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, 16(s0)
        j L11
L12:
        ld a0, 24(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        lbu a0, 0(a0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_length:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        li a0, 0
        sd a0, -8(s0)
L14:
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L15
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L14
L15:
        ld a0, -8(s0)
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_pad:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -16
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_length
        addi sp, sp, 8
        sd a0, -8(s0)
        ld a0, 16(s0)
        sd a0, -16(s0)
L16:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L18
        li a0, 32
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
L17:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L16
L18:
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_put:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        la t0, g_COUNT
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L19
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L19:
        la a0, b_CAB
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la t0, g_COUNT
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 5
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 48(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sd a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 40(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sd a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sd a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 24
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sd a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sd a0, 0(a1)
        la t0, g_COUNT
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        la t0, g_COUNT
        
        sd a0, 0(t0)
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_find:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        li a0, 0
        sd a0, -8(s0)
        la t0, g_COUNT
        
        ld a0, 0(t0)
        sd a0, -24(s0)
L21:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L23
        la a0, b_CAB
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 5
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        ld a0, -16(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L24
        ld a0, -16(s0)
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L24:
L22:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L21
L23:
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_run:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        sd a0, -8(s0)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L26
        ld a0, 24(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_1
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L26:
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        jalr a0
        addi sp, sp, 8
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_hello:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        la a0, s_2
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_0
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_3
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_primes:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -32
        la a0, s_4
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        li a0, 2
        sd a0, -8(s0)
        li a0, 100
        sd a0, -32(s0)
L28:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L30
        li a0, 2
        sd a0, -16(s0)
        li a0, 1
        sd a0, -24(s0)
L31:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        xori a0, a0, 1
        bnez a0, . + 8
        j L32
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        rem a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L33
        li a0, 0
        sd a0, -24(s0)
        j L32
L33:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        j L31
L32:
        ld a0, -24(s0)
        bnez a0, . + 8
        j L35
        li a0, 32
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
L35:
L29:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L28
L30:
        call f_nl
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_fib:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -40
        la a0, s_5
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        li a0, 0
        sd a0, -8(s0)
        li a0, 1
        sd a0, -16(s0)
        li a0, 0
        sd a0, -24(s0)
        li a0, 23
        sd a0, -40(s0)
L37:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -40(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L39
        li a0, 32
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -32(s0)
        ld a0, -16(s0)
        sd a0, -8(s0)
        ld a0, -32(s0)
        sd a0, -16(s0)
L38:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -24(s0)
        j L37
L39:
        call f_nl
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_total:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        li a0, 0
        sd a0, -8(s0)
        li a0, 1
        sd a0, -16(s0)
        li a0, 101
        sd a0, -24(s0)
L40:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L42
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
L41:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        j L40
L42:
        la a0, s_6
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        call f_nl
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_move:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        ld a0, 40(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L43
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L43:
        ld a0, 40(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_move
        addi sp, sp, 32
        la t0, g_MOVES
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        la t0, g_MOVES
        
        sd a0, 0(t0)
        ld a0, 40(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_move
        addi sp, sp, 32
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_hanoi:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        li a0, 0
        la t0, g_MOVES
        
        sd a0, 0(t0)
        li a0, 10
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 3
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 2
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_move
        addi sp, sp, 32
        la a0, s_7
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la t0, g_MOVES
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_8
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_sort:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -56
        ld a0, 16(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L45
        la a0, s_9
        
        sd a0, 16(s0)
L45:
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_length
        addi sp, sp, 8
        sd a0, -8(s0)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 31
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        bnez a0, . + 8
        j L47
        li a0, 31
        sd a0, -8(s0)
L47:
        li a0, 0
        sd a0, -16(s0)
        ld a0, -8(s0)
        sd a0, -40(s0)
L49:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -40(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L51
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
L50:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        j L49
L51:
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        li a0, 0
        sd a0, -16(s0)
        ld a0, -8(s0)
        sd a0, -48(s0)
L52:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -48(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L54
        li a0, 0
        sd a0, -24(s0)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        sd a0, -56(s0)
L55:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -56(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L57
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        bnez a0, . + 8
        j L58
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        sd a0, -32(s0)
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
L58:
L56:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -24(s0)
        j L55
L57:
L53:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        j L52
L54:
        la a0, s_10
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, b_WORK
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_11
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_bits:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -32
        li a0, 7
        sd a0, -8(s0)
        li a0, -6
        sd a0, -16(s0)
        li a0, 12
        sd a0, -24(s0)
        lui a0, 0x7
        addiw a0, a0, 1328
        sd a0, -32(s0)
        la a0, s_12
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        li a0, 64
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_13
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_14
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        li a0, 1
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sll a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_15
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 9
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        sra a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_16
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        div a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_17
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        rem a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_18
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        xor a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_19
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -24(s0)
        not a0, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_3
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_echo:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        ld a0, 16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_free_place:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        la a0, b_SLOTS
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la t0, g_USED
        
        ld a0, 0(t0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 15
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, -16
        ld a1, 0(sp)
        addi sp, sp, 8
        and a0, a1, a0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_room:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        lui a0, 0x40
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 256
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L60
        la a0, s_20
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L60:
        la a0, s_21
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        call f_free_place
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_22
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, b_SLOTS
        
        addi sp, sp, -8
        sd a0, 0(sp)
        lui a0, 0x40
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_free_place
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_23
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_hexin:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -32
        li a0, 0
        sd a0, -8(s0)
        li a0, 0
        sd a0, -16(s0)
L62:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 2
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L63
        call f___getc
        sd a0, -24(s0)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L64
        j L62
L64:
        li a0, -1
        sd a0, -32(s0)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 48
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L68
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 57
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        xori a0, a0, 1
L68:
        bnez a0, . + 8
        j L66
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 48
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        sd a0, -32(s0)
        j L67
L66:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 97
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L71
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 102
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        xori a0, a0, 1
L71:
        bnez a0, . + 8
        j L69
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 87
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        sd a0, -32(s0)
        j L70
L69:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 65
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L74
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 70
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        xori a0, a0, 1
L74:
        bnez a0, . + 8
        j L72
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 55
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        sd a0, -32(s0)
        j L73
L72:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 46
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L75
        li a0, -1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L75:
L73:
L70:
L67:
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L77
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
L77:
        j L62
L63:
        ld a0, -8(s0)
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_load:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -56
        lui a0, 0x40
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 256
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L79
        call f_room
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L79:
        call f_free_place
        sd a0, -8(s0)
        li a0, 72
        sd a0, -16(s0)
        la a0, s_24
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        sd a0, -24(s0)
L81:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L82
        call f_hexin
        sd a0, -56(s0)
        ld a0, -56(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L83
        la a0, s_25
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L83:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -56(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -24(s0)
        j L81
L82:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        sd a0, -32(s0)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        sd a0, -40(s0)
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 79
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L85
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 77
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L85
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 2
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 83
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L85
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 3
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 65
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L85
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 4
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
L85:
        sd a0, -48(s0)
        ld a0, -48(s0)
        bnez a0, . + 8
        j L86
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L86
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L86
        ld a0, -40(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L86
        ld a0, -40(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, b_SLOTS
        
        addi sp, sp, -8
        sd a0, 0(sp)
        lui a0, 0x40
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        xori a0, a0, 1
        bnez a0, . + 8
        j L86
        la t0, g_COUNT
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
L86:
        sd a0, -48(s0)
L87:
        call f_hexin
        sd a0, -56(s0)
        ld a0, -56(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L89
        j L88
L89:
        ld a0, -48(s0)
        bnez a0, . + 8
        j L93
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
L93:
        bnez a0, . + 8
        j L91
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -56(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
L91:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -24(s0)
        j L87
L88:
        ld a0, -48(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L96
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -32(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
L96:
        bnez a0, . + 8
        j L94
        la a0, s_26
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L94:
L97:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -40(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L98
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -24(s0)
        j L97
L98:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 40
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 48
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 56
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 24
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -40(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, b_SLOTS
        
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        la t0, g_USED
        
        sd a0, 0(t0)
        la a0, s_27
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_28
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -32(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_29
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_listing:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        li a0, 0
        sd a0, -8(s0)
        la t0, g_COUNT
        
        ld a0, 0(t0)
        sd a0, -24(s0)
L99:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L101
        la a0, b_CAB
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 5
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        la a0, s_30
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -16(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 10
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_pad
        addi sp, sp, 16
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 6
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_pad
        addi sp, sp, 16
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
L100:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L99
L101:
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_selftest:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        la a0, s_31
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 0
        sd a0, -8(s0)
        la t0, g_COUNT
        
        ld a0, 0(t0)
        sd a0, -24(s0)
L102:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -24(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L104
        la a0, b_CAB
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 5
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        mul a0, a1, a0
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -16(s0)
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L107
        ld a0, -16(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_32
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
L107:
        bnez a0, . + 8
        j L105
        la a0, s_30
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -16(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_pad
        addi sp, sp, 16
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_33
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_run
        addi sp, sp, 16
L105:
L103:
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L102
L104:
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_readline:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -16
        li a0, 0
        sd a0, -8(s0)
L108:
        call f___getc
        sd a0, -16(s0)
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        bnez a0, . + 8
        j L110
        j L108
L110:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 13
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L112
        j L109
L112:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L116
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 127
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
L116:
        bnez a0, . + 8
        j L114
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a0, a1
        bnez a0, . + 8
        j L117
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        sd a0, -8(s0)
        li a0, 8
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        li a0, 32
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
        li a0, 8
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
L117:
        j L108
L114:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L121
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 78
        ld a1, 0(sp)
        addi sp, sp, 8
        slt a0, a1, a0
L121:
        bnez a0, . + 8
        j L119
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -16(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f___putc
        addi sp, sp, 8
L119:
        j L108
L109:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        call f_nl
        ld a0, -8(s0)
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_command:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        la a0, b_LINE
        
        sd a0, -8(s0)
L122:
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L124
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
L124:
        bnez a0, . + 8
        j L123
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L122
L123:
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L125
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
L127:
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L128
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L127
L128:
L125:
        la a0, b_LINE
        
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L129
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L129:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_34
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L131
        la a0, s_35
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_36
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_37
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_38
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_39
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_40
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_41
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_42
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L131:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_43
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L133
        call f_listing
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L133:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_44
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L135
        call f_selftest
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L135:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_45
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L137
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L137:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_46
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L139
        call f_room
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L139:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_47
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L141
        call f_load
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L141:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_48
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        beqz a0, . + 8
        j L145
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_49
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
L145:
        bnez a0, . + 8
        j L143
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_find
        addi sp, sp, 8
        sd a0, -24(s0)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L146
        la a0, s_50
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        j L147
L146:
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_49
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L148
        la a0, s_51
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -24(s0)
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_52
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 8
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_53
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 16
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        j L149
L148:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 24
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L150
        la a0, s_54
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        j L151
L150:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 24
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        ld a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
L151:
L149:
L147:
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L143:
        la a0, b_LINE
        
        sd a0, -16(s0)
        la a0, b_LINE
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_55
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_same
        addi sp, sp, 16
        bnez a0, . + 8
        j L152
        ld a0, -8(s0)
        sd a0, -16(s0)
L154:
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L156
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        snez a0, a0
L156:
        bnez a0, . + 8
        j L155
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
        j L154
L155:
        ld a0, -8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 32
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L157
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sb a0, 0(a1)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 1
        ld a1, 0(sp)
        addi sp, sp, 8
        add a0, a1, a0
        sd a0, -8(s0)
L157:
L152:
        ld a0, -16(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_find
        addi sp, sp, 8
        sd a0, -24(s0)
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L159
        la a0, s_56
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
L159:
        ld a0, -24(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        ld a0, -8(s0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_run
        addi sp, sp, 16
        li a0, 1
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
f_main:
        addi sp, sp, -16
        mv t0, ra
        sd t0, 8(sp)
        sd s0, 0(sp)
        mv s0, sp
        la a0, s_57
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_58
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_59
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_60
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_61
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_58
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_62
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_63
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_64
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_66
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_hello
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_67
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_68
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_primes
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_69
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_70
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_fib
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_71
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_72
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_total
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_73
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_74
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_hanoi
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_75
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_76
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_sort
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_77
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_78
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_bits
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        la a0, s_32
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_65
        
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, s_79
        
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        addi sp, sp, -8
        sd a0, 0(sp)
        la a0, f_echo
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_put
        addi sp, sp, 40
        call f_nl
        la a0, s_80
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la a0, s_0
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        la a0, s_81
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        la t0, g_COUNT
        
        ld a0, 0(t0)
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_putn
        addi sp, sp, 8
        la a0, s_82
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        call f_selftest
L161:
        la a0, s_83
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_puts
        addi sp, sp, 8
        call f_readline
        call f_command
        addi sp, sp, -8
        sd a0, 0(sp)
        li a0, 0
        ld a1, 0(sp)
        addi sp, sp, 8
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L163
        j L162
L163:
        j L161
L162:
        la a0, s_84
        
        addi sp, sp, -8
        sd a0, 0(sp)
        call f_say
        addi sp, sp, 8
        j halted
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        li a0, 0
        mv sp, s0
        ld s0, 0(sp)
        ld t0, 8(sp)
        mv ra, t0
        addi sp, sp, 16
        ret
        .balign 8
s_0:
        .ascii "RISC-V 64"; .byte 0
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
