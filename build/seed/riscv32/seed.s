# Seed.asmo for RISC-V 32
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
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        li a0, 2
        la t0, g_OWNER
        
        sw a0, 0(t0)
        call f_main
        j halted
f___putc:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
L1:
        lui a0, 0x10000
        addi a0, a0, 5
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        and a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L2
        j L1
L2:
        lui a0, 0x10000
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f___getc:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lui a0, 0x10000
        addi a0, a0, 5
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        and a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L3
        li a0, -1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L3:
        lui a0, 0x10000
        lbu a0, 0(a0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_puts:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
L5:
        lw a0, 8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L6
        lw a0, 8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, 8(s0)
        j L5
L6:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_putn:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L7
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        div a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
L7:
        li a0, 48
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        rem a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_nl:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        li a0, 13
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 10
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_head:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        li a0, 32
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_seal:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        xor a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        xor a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        xor a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -1202
        lw a1, 0(sp)
        addi sp, sp, 4
        xor a0, a1, a0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_write:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -1202
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -690
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, 24(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_fill:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        li a0, 0
        sw a0, -4(s0)
        lw a0, 12(s0)
        sw a0, -8(s0)
L9:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L11
        lw a0, 16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
L10:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L9
L11:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_start:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 15
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, -16
        lw a1, 0(sp)
        addi sp, sp, 4
        and a0, a1, a0
        la t0, g_TM_FROM
        
        sw a0, 0(t0)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, -16
        lw a1, 0(sp)
        addi sp, sp, 4
        and a0, a1, a0
        la t0, g_TM_BYTES
        
        sw a0, 0(t0)
        li a0, 0
        la t0, g_TM_FAULTS
        
        sw a0, 0(t0)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 256
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L12
        li a0, 0
        la t0, g_TM_BYTES
        
        sw a0, 0(t0)
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L12:
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 229
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_fill
        addi sp, sp, 12
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_write
        addi sp, sp, 20
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_inside:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_holds:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_sound:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -4(s0)
        lw a0, 8(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -1202
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        beqz a0, . + 8
        j L16
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L16:
        bnez a0, . + 8
        j L14
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L14:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        beqz a0, . + 8
        j L19
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
L19:
        bnez a0, . + 8
        j L17
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L17:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L20
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -690
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L20:
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_next:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_sound
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L23
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L23:
        bnez a0, . + 8
        j L21
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L21:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, 8(s0)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L24
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L24:
        lw a0, 8(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_find:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L26
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L26:
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -4(s0)
L28:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L29
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L32
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
L32:
        bnez a0, . + 8
        j L30
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L30:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -4(s0)
        j L28
L29:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_free:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        li a0, 0
        sw a0, -4(s0)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -8(s0)
L33:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L35
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L35:
        bnez a0, . + 8
        j L34
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L36
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_holds
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
L36:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -8(s0)
        j L33
L34:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_largest:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        li a0, 0
        sw a0, -4(s0)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -8(s0)
L38:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L40
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L40:
        bnez a0, . + 8
        j L39
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L43
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L44
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_holds
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_holds
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
L44:
L43:
        bnez a0, . + 8
        j L41
        lw a0, -8(s0)
        sw a0, -4(s0)
L41:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -8(s0)
        j L38
L39:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_may:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        call f_tm_free
        sw a0, -4(s0)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L45
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L45:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L47
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L47:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        div a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_give:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -32
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L51
        lw a0, 20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        beqz a0, . + 8
        j L51
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        beqz a0, . + 8
        j L51
        lw a0, 20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_may
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
L51:
        bnez a0, . + 8
        j L49
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L49:
        call f_tm_head
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 15
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, -16
        lw a1, 0(sp)
        addi sp, sp, 4
        and a0, a1, a0
        sw a0, -4(s0)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -8(s0)
L52:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L53
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L56
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L56
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L57
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L57:
L56:
        bnez a0, . + 8
        j L54
        j L53
L54:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -8(s0)
        j L52
L53:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L58
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L58:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -12(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L60
        lw a0, -12(s0)
        sw a0, -4(s0)
L60:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        sw a0, -16(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -20(s0)
        li a0, 0
        sw a0, -24(s0)
        li a0, 0
        sw a0, -28(s0)
        lw a0, -20(s0)
        sw a0, -32(s0)
L62:
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -32(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L64
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 229
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L65
        li a0, 1
        sw a0, -24(s0)
L65:
L63:
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -28(s0)
        j L62
L64:
        lw a0, -24(s0)
        bnez a0, . + 8
        j L67
        la t0, g_TM_FAULTS
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        la t0, g_TM_FAULTS
        
        sw a0, 0(t0)
        la a0, s_1
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
L67:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L69
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_write
        addi sp, sp, 20
L69:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_write
        addi sp, sp, 20
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_head
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_fill
        addi sp, sp, 12
        lw a0, -16(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_take:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -20
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_find
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L73
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        beqz a0, . + 8
        j L73
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L73:
        bnez a0, . + 8
        j L71
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L71:
        lw a0, -4(s0)
        sw a0, -8(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -12(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -16(s0)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L76
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L76
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_sound
        addi sp, sp, 4
L76:
        bnez a0, . + 8
        j L74
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -12(s0)
L74:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L79
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -690
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L79:
        bnez a0, . + 8
        j L77
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -20(s0)
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L82
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_sound
        addi sp, sp, 4
        bnez a0, . + 8
        j L82
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L82:
        bnez a0, . + 8
        j L80
        lw a0, -20(s0)
        sw a0, -8(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -12(s0)
L80:
L77:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 229
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_fill
        addi sp, sp, 12
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_write
        addi sp, sp, 20
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_hand:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_find
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L85
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        beqz a0, . + 8
        j L85
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L85
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
L85:
        bnez a0, . + 8
        j L83
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L83:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_lock:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_find
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L88
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        beqz a0, . + 8
        j L88
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L88:
        bnez a0, . + 8
        j L86
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L86:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_whose:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_find
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L89
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L89:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_off:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        li a0, 0
        sw a0, -4(s0)
        li a0, 1
        sw a0, -8(s0)
L91:
        lw a0, -8(s0)
        bnez a0, . + 8
        j L93
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L93:
        bnez a0, . + 8
        j L92
        li a0, 0
        sw a0, -8(s0)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -12(s0)
L94:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L95
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L98
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L99
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L99:
L98:
        bnez a0, . + 8
        j L96
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_take
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        li a0, 1
        sw a0, -8(s0)
        j L95
L96:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -12(s0)
        j L94
L95:
        j L91
L92:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_leave:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L100
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L100:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_off
        addi sp, sp, 8
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_end_call:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L102
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L102:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_off
        addi sp, sp, 8
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_list:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L104
        la a0, s_2
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L104:
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -4(s0)
L106:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L107
        la a0, s_3
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        la a0, s_4
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        la a0, s_5
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L108
        la a0, s_6
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        j L109
L108:
        la a0, s_7
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -8(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L110
        la a0, s_8
        
        j L111
L110:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L112
        la a0, s_9
        
        j L113
L112:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L114
        la a0, s_10
        
        j L115
L114:
        la a0, s_11
        
L115:
L113:
L111:
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -8(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L116
        la a0, s_12
        
        j L117
L116:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L118
        la a0, s_13
        
        j L119
L118:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L120
        la a0, s_14
        
        j L121
L120:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L122
        la a0, s_15
        
        j L123
L122:
        la a0, s_16
        
L123:
L121:
L119:
L117:
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
L109:
        call f_tm_nl
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -4(s0)
        j L106
L107:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_tm_check:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -32
        li a0, 0
        sw a0, -4(s0)
        li a0, 0
        sw a0, -8(s0)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        sw a0, -12(s0)
L124:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L126
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L126:
        bnez a0, . + 8
        j L125
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -16(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_sound
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L127
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        la a0, s_17
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        lw a0, -12(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -1202
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        beqz a0, . + 8
        j L131
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_seal
        addi sp, sp, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L131:
        bnez a0, . + 8
        j L129
        la a0, s_18
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L129:
        la a0, s_19
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        la a0, s_20
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
        j L128
L127:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L132
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        sw a0, -20(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_holds
        addi sp, sp, 4
        sw a0, -24(s0)
        li a0, 0
        sw a0, -28(s0)
        lw a0, -24(s0)
        sw a0, -32(s0)
L134:
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -32(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L136
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 229
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L137
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        la a0, s_21
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_FROM
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_putn
        addi sp, sp, 4
        la a0, s_22
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
        j L136
L137:
L135:
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -28(s0)
        j L134
L136:
L132:
L128:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_next
        addi sp, sp, 4
        sw a0, -12(s0)
        j L124
L125:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L139
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        la a0, s_23
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_puts
        addi sp, sp, 4
        call f_tm_nl
L139:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_puts:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
L141:
        lw a0, 8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L142
        lw a0, 8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, 8(s0)
        j L141
L142:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_nl:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        li a0, 13
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 10
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_say:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        call f_nl
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_putn:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L143
        li a0, 45
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        lw a0, 8(s0)
        neg a0, a0
        sw a0, 8(s0)
L143:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L145
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        div a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
L145:
        li a0, 48
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        rem a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_same:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
L147:
        lw a0, 12(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L149
        lw a0, 12(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L149:
        bnez a0, . + 8
        j L148
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, 12(s0)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, 8(s0)
        j L147
L148:
        lw a0, 12(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_length:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        li a0, 0
        sw a0, -4(s0)
L150:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L151
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L150
L151:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_pad:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_length
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, 8(s0)
        sw a0, -8(s0)
L152:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L154
        li a0, 32
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
L153:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L152
L154:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_put:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L155
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L155:
        la a0, b_CAB
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 24(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        la t0, g_COUNT
        
        sw a0, 0(t0)
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_find:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        li a0, 0
        sw a0, -4(s0)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        sw a0, -12(s0)
L157:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L159
        la a0, b_CAB
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        lw a0, -8(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L160
        lw a0, -8(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L160:
L158:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L157
L159:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_run:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -4
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L162
        lw a0, 12(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_24
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L162:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        jalr a0
        addi sp, sp, 4
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_hello:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        la a0, s_25
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_0
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_22
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_primes:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -16
        la a0, s_26
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 2
        sw a0, -4(s0)
        li a0, 100
        sw a0, -16(s0)
L164:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L166
        li a0, 2
        sw a0, -8(s0)
        li a0, 1
        sw a0, -12(s0)
L167:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        xori a0, a0, 1
        bnez a0, . + 8
        j L168
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        rem a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L169
        li a0, 0
        sw a0, -12(s0)
        j L168
L169:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L167
L168:
        lw a0, -12(s0)
        bnez a0, . + 8
        j L171
        li a0, 32
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
L171:
L165:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L164
L166:
        call f_nl
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_fib:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -20
        la a0, s_27
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 0
        sw a0, -4(s0)
        li a0, 1
        sw a0, -8(s0)
        li a0, 0
        sw a0, -12(s0)
        li a0, 23
        sw a0, -20(s0)
L173:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L175
        li a0, 32
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -16(s0)
        lw a0, -8(s0)
        sw a0, -4(s0)
        lw a0, -16(s0)
        sw a0, -8(s0)
L174:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -12(s0)
        j L173
L175:
        call f_nl
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_total:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        li a0, 0
        sw a0, -4(s0)
        li a0, 1
        sw a0, -8(s0)
        li a0, 101
        sw a0, -12(s0)
L176:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L178
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
L177:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L176
L178:
        la a0, s_28
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        call f_nl
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_move:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L179
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L179:
        lw a0, 20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_move
        addi sp, sp, 16
        la t0, g_MOVES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        la t0, g_MOVES
        
        sw a0, 0(t0)
        lw a0, 20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_move
        addi sp, sp, 16
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_hanoi:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        li a0, 0
        la t0, g_MOVES
        
        sw a0, 0(t0)
        li a0, 10
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_move
        addi sp, sp, 16
        la a0, s_29
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la t0, g_MOVES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_30
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_sort:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -28
        lw a0, 8(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L181
        la a0, s_31
        
        sw a0, 8(s0)
L181:
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_length
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 31
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        bnez a0, . + 8
        j L183
        li a0, 31
        sw a0, -4(s0)
L183:
        li a0, 0
        sw a0, -8(s0)
        lw a0, -4(s0)
        sw a0, -20(s0)
L185:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L187
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
L186:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L185
L187:
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        li a0, 0
        sw a0, -8(s0)
        lw a0, -4(s0)
        sw a0, -24(s0)
L188:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -24(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L190
        li a0, 0
        sw a0, -12(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -28(s0)
L191:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L193
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        bnez a0, . + 8
        j L194
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        sw a0, -16(s0)
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
L194:
L192:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -12(s0)
        j L191
L193:
L189:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L188
L190:
        la a0, s_32
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, b_WORK
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_33
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_bits:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -16
        li a0, 7
        sw a0, -4(s0)
        li a0, -6
        sw a0, -8(s0)
        li a0, 12
        sw a0, -12(s0)
        lui a0, 0x7
        addi a0, a0, 1328
        sw a0, -16(s0)
        la a0, s_34
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 32
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_35
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_36
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 1
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sll a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_37
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 9
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        sra a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_38
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        div a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_39
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        rem a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_40
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        xor a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_41
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        not a0, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_22
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_echo:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_room:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L196
        la a0, s_42
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L196:
        call f_tm_largest
        sw a0, -4(s0)
        li a0, 0
        sw a0, -8(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L198
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_holds
        addi sp, sp, 4
        sw a0, -8(s0)
        la t0, g_OWNER
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_may
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L200
        la t0, g_OWNER
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_may
        addi sp, sp, 4
        sw a0, -8(s0)
L200:
L198:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 64
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L202
        la a0, s_43
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L202:
        la a0, s_44
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_45
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_46
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_hexin:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -16
        li a0, 0
        sw a0, -4(s0)
        li a0, 0
        sw a0, -8(s0)
L204:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L205
        call f___getc
        sw a0, -12(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L206
        j L204
L206:
        li a0, -1
        sw a0, -16(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 48
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L210
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 57
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        xori a0, a0, 1
L210:
        bnez a0, . + 8
        j L208
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 48
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -16(s0)
        j L209
L208:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 97
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L213
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 102
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        xori a0, a0, 1
L213:
        bnez a0, . + 8
        j L211
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 87
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -16(s0)
        j L212
L211:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 65
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L216
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 70
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        xori a0, a0, 1
L216:
        bnez a0, . + 8
        j L214
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 55
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -16(s0)
        j L215
L214:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 46
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L217
        li a0, -1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L217:
L215:
L212:
L209:
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L219
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
L219:
        j L204
L205:
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_load:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -36
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L221
        call f_room
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L221:
        li a0, 40
        sw a0, -4(s0)
        la a0, s_47
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        sw a0, -8(s0)
L223:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L224
        call f_hexin
        sw a0, -28(s0)
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L225
        la a0, s_48
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L225:
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L223
L224:
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -12(s0)
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        sw a0, -16(s0)
        la a0, b_HEADBUF
        
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 79
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L227
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 77
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L227
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 83
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L227
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 65
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L227:
        sw a0, -20(s0)
        lw a0, -20(s0)
        bnez a0, . + 8
        j L228
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L228
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L228
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L228
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
L228:
        sw a0, -20(s0)
        li a0, 0
        sw a0, -24(s0)
        lw a0, -20(s0)
        bnez a0, . + 8
        j L229
        la t0, g_OWNER
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_give
        addi sp, sp, 20
        sw a0, -24(s0)
L229:
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L231
        li a0, 0
        sw a0, -32(s0)
        lw a0, -4(s0)
        sw a0, -36(s0)
L233:
        lw a0, -32(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -36(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L235
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -32(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, b_HEADBUF
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -32(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lbu a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
L234:
        lw a0, -32(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -32(s0)
        j L233
L235:
L231:
L236:
        call f_hexin
        sw a0, -28(s0)
        lw a0, -28(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L238
        j L237
L238:
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L242
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
L242:
        bnez a0, . + 8
        j L240
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -28(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
L240:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        j L236
L237:
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L245
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L245:
        bnez a0, . + 8
        j L243
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L246
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_take
        addi sp, sp, 4
L246:
        la a0, s_49
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L243:
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_lock
        addi sp, sp, 4
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 24
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 28
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la t0, g_OWNER
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        la t0, g_OWNER
        
        sw a0, 0(t0)
        la a0, s_50
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_51
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_52
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_drop:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -20
        lw a0, 8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_find
        addi sp, sp, 4
        sw a0, -4(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L248
        la a0, s_53
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L248:
        li a0, 0
        sw a0, -8(s0)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L250
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_whose
        addi sp, sp, 4
        sw a0, -8(s0)
L250:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L252
        la a0, s_54
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L252:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_leave
        addi sp, sp, 4
        la a0, b_CAB
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -12(s0)
L254:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L255
        li a0, 0
        sw a0, -16(s0)
        li a0, 5
        sw a0, -20(s0)
L256:
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -20(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L258
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
L257:
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -16(s0)
        j L256
L258:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 20
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L254
L255:
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        la t0, g_COUNT
        
        sw a0, 0(t0)
        la a0, s_55
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_trial:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -24
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L259
        la a0, s_56
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L259:
        li a0, 7
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 100
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_give
        addi sp, sp, 20
        sw a0, -4(s0)
        li a0, 7
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1000
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_give
        addi sp, sp, 20
        sw a0, -8(s0)
        li a0, 8
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 64
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_give
        addi sp, sp, 20
        sw a0, -12(s0)
        la a0, s_57
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        call f_tm_list
        la a0, s_58
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_whose
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_59
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 9
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_hand
        addi sp, sp, 8
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_whose
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_60
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_61
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 7
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_free
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 2
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 3
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_give
        addi sp, sp, 20
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L261
        la a0, s_62
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        j L262
L261:
        la a0, s_63
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
L262:
        la a0, s_64
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        li a0, 7
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_end_call
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_65
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_66
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_find
        addi sp, sp, 4
        sw a0, -16(s0)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -16(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -20(s0)
        call f_tm_largest
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_inside
        addi sp, sp, 4
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 40
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -24(s0)
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        call f_tm_check
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_67
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        lw a0, -20(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x6
        addi a0, a0, -690
        lw a1, 0(sp)
        addi sp, sp, 4
        sw a0, 0(a1)
        lw a0, -24(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 229
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        li a0, 7
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_leave
        addi sp, sp, 4
        li a0, 9
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_leave
        addi sp, sp, 4
        la a0, s_68
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        call f_tm_check
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_69
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        call f_tm_list
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_listing:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        li a0, 0
        sw a0, -4(s0)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        sw a0, -12(s0)
L263:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L265
        la a0, b_CAB
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        la a0, s_70
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -8(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 10
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_pad
        addi sp, sp, 8
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 6
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_pad
        addi sp, sp, 8
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
L264:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L263
L265:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_selftest:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        la a0, s_71
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 0
        sw a0, -4(s0)
        la t0, g_COUNT
        
        lw a0, 0(t0)
        sw a0, -12(s0)
L266:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -12(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L268
        la a0, b_CAB
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 5
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        mul a0, a1, a0
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -8(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 16
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L271
        lw a0, -8(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_72
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L271:
        bnez a0, . + 8
        j L269
        la a0, s_70
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -8(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_pad
        addi sp, sp, 8
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_73
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_run
        addi sp, sp, 8
L269:
L267:
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L266
L268:
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_readline:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -8
        li a0, 0
        sw a0, -4(s0)
L272:
        call f___getc
        sw a0, -8(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        bnez a0, . + 8
        j L274
        j L272
L274:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 13
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L276
        j L273
L276:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        beqz a0, . + 8
        j L280
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 127
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
L280:
        bnez a0, . + 8
        j L278
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a0, a1
        bnez a0, . + 8
        j L281
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        sw a0, -4(s0)
        li a0, 8
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 32
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
        li a0, 8
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
L281:
        j L272
L278:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
        xori a0, a0, 1
        bnez a0, . + 8
        j L285
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 78
        lw a1, 0(sp)
        addi sp, sp, 4
        slt a0, a1, a0
L285:
        bnez a0, . + 8
        j L283
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -8(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f___putc
        addi sp, sp, 4
L283:
        j L272
L273:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        call f_nl
        lw a0, -4(s0)
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_command:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        addi sp, sp, -12
        la a0, b_LINE
        
        sw a0, -4(s0)
L286:
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L288
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L288:
        bnez a0, . + 8
        j L287
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L286
L287:
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L289
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
L291:
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L292
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L291
L292:
L289:
        la a0, b_LINE
        
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L293
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L293:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_74
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L295
        la a0, s_75
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_76
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_77
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_78
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_79
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_80
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_81
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_82
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_83
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_84
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_85
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_86
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L295:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_87
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L297
        call f_listing
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L297:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_88
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L299
        call f_selftest
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L299:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_89
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L301
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L301:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_90
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L303
        call f_room
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L303:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_91
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L305
        call f_load
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L305:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_92
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L307
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_drop
        addi sp, sp, 4
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L307:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_93
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L309
        call f_tm_list
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L309:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_94
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L311
        call f_tm_check
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_95
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L311:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_96
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L313
        call f_trial
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L313:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_97
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        beqz a0, . + 8
        j L317
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_98
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
L317:
        bnez a0, . + 8
        j L315
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_find
        addi sp, sp, 4
        sw a0, -12(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L318
        la a0, s_53
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        j L319
L318:
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_98
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L320
        la a0, s_99
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_100
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 4
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_101
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 8
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        j L321
L320:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L322
        la a0, s_102
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        j L323
L322:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 12
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        lw a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
L323:
L321:
L319:
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L315:
        la a0, b_LINE
        
        sw a0, -8(s0)
        la a0, b_LINE
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_103
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_same
        addi sp, sp, 8
        bnez a0, . + 8
        j L324
        lw a0, -4(s0)
        sw a0, -8(s0)
L326:
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
        bnez a0, . + 8
        j L328
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        snez a0, a0
L328:
        bnez a0, . + 8
        j L327
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
        j L326
L327:
        lw a0, -4(s0)
        lbu a0, 0(a0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 32
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L329
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sb a0, 0(a1)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 1
        lw a1, 0(sp)
        addi sp, sp, 4
        add a0, a1, a0
        sw a0, -4(s0)
L329:
L324:
        lw a0, -8(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_find
        addi sp, sp, 4
        sw a0, -12(s0)
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L331
        la a0, s_104
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
L331:
        lw a0, -12(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        lw a0, -4(s0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_run
        addi sp, sp, 8
        li a0, 1
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
f_main:
        addi sp, sp, -8
        mv t0, ra
        sw t0, 4(sp)
        sw s0, 0(sp)
        mv s0, sp
        la a0, s_105
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_106
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_107
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_108
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_109
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_106
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_110
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_111
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_112
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_114
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_hello
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_115
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_116
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_primes
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_117
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_118
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_fib
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_119
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_120
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_total
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_121
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_122
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_hanoi
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_123
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_124
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_sort
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_125
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_126
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_bits
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        la a0, s_72
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_113
        
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, s_127
        
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        addi sp, sp, -4
        sw a0, 0(sp)
        la a0, f_echo
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_put
        addi sp, sp, 20
        call f_nl
        la a0, b_SLOTS
        
        addi sp, sp, -4
        sw a0, 0(sp)
        lui a0, 0x40
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_tm_start
        addi sp, sp, 8
        la a0, s_128
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la a0, s_0
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_129
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la t0, g_COUNT
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_130
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        la a0, s_131
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        la t0, g_TM_BYTES
        
        lw a0, 0(t0)
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_putn
        addi sp, sp, 4
        la a0, s_132
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        call f_selftest
L333:
        la a0, s_133
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_puts
        addi sp, sp, 4
        call f_readline
        call f_command
        addi sp, sp, -4
        sw a0, 0(sp)
        li a0, 0
        lw a1, 0(sp)
        addi sp, sp, 4
        sub a0, a1, a0
        seqz a0, a0
        bnez a0, . + 8
        j L335
        j L334
L335:
        j L333
L334:
        la a0, s_134
        
        addi sp, sp, -4
        sw a0, 0(sp)
        call f_say
        addi sp, sp, 4
        j halted
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        li a0, 0
        mv sp, s0
        lw s0, 0(sp)
        lw t0, 4(sp)
        mv ra, t0
        addi sp, sp, 8
        ret
        .balign 8
s_0:
        .ascii "RISC-V 32"; .byte 0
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
