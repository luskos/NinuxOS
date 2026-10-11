# Seed.asmo for MIPS32 (little-endian)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .set noreorder
        .set noat
        .text
boot:
        la $sp, boot_stack_top
        
        jal f___start
        nop
halted:
        j halted
        nop
f___start:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        li $v0, 2
        la $t0, g_OWNER
        
        sw $v0, 0($t0)
        jal f_main
        nop
        j halted
        nop
f___putc:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
L1:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3fd
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L2
        nop
        j L1
        nop
L2:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3f8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f___getc:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lui $v0, 0xb800
        ori $v0, $v0, 0x3fd
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L3
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L3:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3f8
        lbu $v0, 0($v0)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_puts:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
L5:
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L6
        nop
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, 8($fp)
        j L5
        nop
L6:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_putn:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L7
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mflo $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
L7:
        li $v0, 48
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mfhi $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_nl:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        li $v0, 13
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_head:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        li $v0, 32
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_seal:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23374
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_write:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23374
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23886
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 24($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_fill:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        li $v0, 0
        sw $v0, -4($fp)
        lw $v0, 12($fp)
        sw $v0, -8($fp)
L9:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L11
        nop
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L10:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L9
        nop
L11:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_start:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 15
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, -16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        la $t0, g_TM_FROM
        
        sw $v0, 0($t0)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, -16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        la $t0, g_TM_BYTES
        
        sw $v0, 0($t0)
        li $v0, 0
        la $t0, g_TM_FAULTS
        
        sw $v0, 0($t0)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 256
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L12
        nop
        li $v0, 0
        la $t0, g_TM_BYTES
        
        sw $v0, 0($t0)
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L12:
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 229
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_fill
        nop
        addiu $sp, $sp, 12
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_write
        nop
        addiu $sp, $sp, 20
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_inside:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_holds:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_sound:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -4($fp)
        lw $v0, 8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23374
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L16
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L16:
        beqz $v0, L14
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L14:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L19
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
L19:
        beqz $v0, L17
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L17:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L20
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23886
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L20:
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_next:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_sound
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L23
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L23:
        beqz $v0, L21
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L21:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, 8($fp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L24
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L24:
        lw $v0, 8($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_find:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L26
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L26:
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -4($fp)
L28:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L29
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L32
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L32:
        beqz $v0, L30
        nop
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L30:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        j L28
        nop
L29:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_free:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        li $v0, 0
        sw $v0, -4($fp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -8($fp)
L33:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L35
        nop
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L35:
        beqz $v0, L34
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L36
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L36:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        j L33
        nop
L34:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_largest:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        li $v0, 0
        sw $v0, -4($fp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -8($fp)
L38:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L40
        nop
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L40:
        beqz $v0, L39
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L43
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L44
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
L44:
L43:
        beqz $v0, L41
        nop
        lw $v0, -8($fp)
        sw $v0, -4($fp)
L41:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        j L38
        nop
L39:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_may:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        jal f_tm_free
        nop
        sw $v0, -4($fp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L45
        nop
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L45:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4096
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L47
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L47:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mflo $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_give:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -32
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L51
        nop
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L51
        nop
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L51
        nop
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_may
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
L51:
        beqz $v0, L49
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L49:
        jal f_tm_head
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 15
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, -16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        sw $v0, -4($fp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -8($fp)
L52:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L53
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L56
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L56
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L57
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L57:
L56:
        beqz $v0, L54
        nop
        j L53
        nop
L54:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        j L52
        nop
L53:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L58
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L58:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L60
        nop
        lw $v0, -12($fp)
        sw $v0, -4($fp)
L60:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        sw $v0, -16($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -20($fp)
        li $v0, 0
        sw $v0, -24($fp)
        li $v0, 0
        sw $v0, -28($fp)
        lw $v0, -20($fp)
        sw $v0, -32($fp)
L62:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L64
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 229
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L65
        nop
        li $v0, 1
        sw $v0, -24($fp)
L65:
L63:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -28($fp)
        j L62
        nop
L64:
        lw $v0, -24($fp)
        beqz $v0, L67
        nop
        la $t0, g_TM_FAULTS
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        la $t0, g_TM_FAULTS
        
        sw $v0, 0($t0)
        la $v0, s_1
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
L67:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L69
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_write
        nop
        addiu $sp, $sp, 20
L69:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_write
        nop
        addiu $sp, $sp, 20
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_head
        nop
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_fill
        nop
        addiu $sp, $sp, 12
        lw $v0, -16($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_take:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -20
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L73
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L73
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L73:
        beqz $v0, L71
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L71:
        lw $v0, -4($fp)
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -12($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L76
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L76
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_sound
        nop
        addiu $sp, $sp, 4
L76:
        beqz $v0, L74
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
L74:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L79
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23886
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L79:
        beqz $v0, L77
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L82
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_sound
        nop
        addiu $sp, $sp, 4
        beqz $v0, L82
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L82:
        beqz $v0, L80
        nop
        lw $v0, -20($fp)
        sw $v0, -8($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
L80:
L77:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 229
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_fill
        nop
        addiu $sp, $sp, 12
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_write
        nop
        addiu $sp, $sp, 20
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_hand:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L85
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L85
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L85
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L85:
        beqz $v0, L83
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L83:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_lock:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L88
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L88
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L88:
        beqz $v0, L86
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L86:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_whose:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L89
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L89:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_off:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        li $v0, 0
        sw $v0, -4($fp)
        li $v0, 1
        sw $v0, -8($fp)
L91:
        lw $v0, -8($fp)
        beqz $v0, L93
        nop
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L93:
        beqz $v0, L92
        nop
        li $v0, 0
        sw $v0, -8($fp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -12($fp)
L94:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L95
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L98
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L99
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L99:
L98:
        beqz $v0, L96
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_take
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        li $v0, 1
        sw $v0, -8($fp)
        j L95
        nop
L96:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -12($fp)
        j L94
        nop
L95:
        j L91
        nop
L92:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_leave:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L100
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L100:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_off
        nop
        addiu $sp, $sp, 8
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_end_call:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L102
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L102:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_off
        nop
        addiu $sp, $sp, 8
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_list:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L104
        nop
        la $v0, s_2
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L104:
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -4($fp)
L106:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L107
        nop
        la $v0, s_3
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_4
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_5
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L108
        nop
        la $v0, s_6
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        j L109
        nop
L108:
        la $v0, s_7
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L110
        nop
        la $v0, s_8
        
        j L111
        nop
L110:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L112
        nop
        la $v0, s_9
        
        j L113
        nop
L112:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L114
        nop
        la $v0, s_10
        
        j L115
        nop
L114:
        la $v0, s_11
        
L115:
L113:
L111:
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L116
        nop
        la $v0, s_12
        
        j L117
        nop
L116:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L118
        nop
        la $v0, s_13
        
        j L119
        nop
L118:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L120
        nop
        la $v0, s_14
        
        j L121
        nop
L120:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L122
        nop
        la $v0, s_15
        
        j L123
        nop
L122:
        la $v0, s_16
        
L123:
L121:
L119:
L117:
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
L109:
        jal f_tm_nl
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        j L106
        nop
L107:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_tm_check:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -32
        li $v0, 0
        sw $v0, -4($fp)
        li $v0, 0
        sw $v0, -8($fp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        sw $v0, -12($fp)
L124:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L126
        nop
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L126:
        beqz $v0, L125
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -16($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_sound
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L127
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        la $v0, s_17
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23374
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L131
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_seal
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L131:
        beqz $v0, L129
        nop
        la $v0, s_18
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L129:
        la $v0, s_19
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_20
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
        j L128
        nop
L127:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L132
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        sw $v0, -20($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        sw $v0, -24($fp)
        li $v0, 0
        sw $v0, -28($fp)
        lw $v0, -24($fp)
        sw $v0, -32($fp)
L134:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L136
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 229
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L137
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        la $v0, s_21
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_FROM
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
        j L136
        nop
L137:
L135:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -28($fp)
        j L134
        nop
L136:
L132:
L128:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_next
        nop
        addiu $sp, $sp, 4
        sw $v0, -12($fp)
        j L124
        nop
L125:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L139
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        la $v0, s_23
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_nl
        nop
L139:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_at:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_new:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L141
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L141:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 31574
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_set:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, 20($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_put:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_get:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_row:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L145
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L145:
        beqz $v0, L143
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L143:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L148
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L148:
        beqz $v0, L146
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L146:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mflo $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_check:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -40
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L151
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L151
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L151
        nop
        lw $v0, 8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 31574
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L151:
        beqz $v0, L149
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L149:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L154
        nop
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
L154:
        beqz $v0, L152
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L152:
        li $v0, 0
        sw $v0, -16($fp)
        lw $v0, -12($fp)
        sw $v0, -40($fp)
L155:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -40($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L157
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        lw $v0, 0($v0)
        sw $v0, -24($fp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -28($fp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -32($fp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L160
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 15
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
L160:
        beqz $v0, L158
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L158:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L161
        nop
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L165
        nop
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        bnez $v0, L165
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        bnez $v0, L165
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
L165:
        beqz $v0, L163
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L163:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L168
        nop
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        bnez $v0, L169
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
L169:
L168:
        beqz $v0, L166
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L166:
L161:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 11
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L170
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_row
        nop
        addiu $sp, $sp, 12
        sw $v0, -36($fp)
        lw $v0, -36($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L174
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_row
        nop
        addiu $sp, $sp, 12
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L174:
        beqz $v0, L172
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L172:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 14
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L177
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_row
        nop
        addiu $sp, $sp, 12
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L177:
        beqz $v0, L175
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L175:
L170:
L156:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L155
        nop
L157:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_work:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -40
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        lw $v0, 0($v0)
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L178
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L178:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L180
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L180:
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        sw $v0, -12($fp)
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        sw $v0, -16($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 11
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L182
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -24($fp)
        li $v0, 0
        sw $v0, -28($fp)
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_row
        nop
        addiu $sp, $sp, 12
        sw $v0, -40($fp)
L184:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -40($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L186
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -32($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 14
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L187
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, -1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sw $v0, -32($fp)
        j L188
        nop
L187:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -36($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 11
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L189
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        sw $v0, -32($fp)
        j L190
        nop
L189:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L191
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        or $v0, $v1, $v0
        sw $v0, -32($fp)
        j L192
        nop
L191:
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sw $v0, -32($fp)
L192:
L190:
L188:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L185:
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -28($fp)
        j L184
        nop
L186:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L182:
        li $v0, 0
        sw $v0, -20($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L193
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        and $v0, $v1, $v0
        sw $v0, -20($fp)
        j L194
        nop
L193:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L195
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        or $v0, $v1, $v0
        sw $v0, -20($fp)
        j L196
        nop
L195:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L197
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sw $v0, -20($fp)
        j L198
        nop
L197:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L199
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, -1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sw $v0, -20($fp)
        j L200
        nop
L199:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L201
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -20($fp)
        j L202
        nop
L201:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 7
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L203
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -20($fp)
        j L204
        nop
L203:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L205
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L207
        nop
        li $v0, 1
        sw $v0, -20($fp)
L207:
        j L206
        nop
L205:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -20($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L209
        nop
        lw $v0, -16($fp)
        sw $v0, -20($fp)
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_run:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -36
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_check
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L211
        nop
        la $t0, g_VT_REFUSED
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        la $t0, g_VT_REFUSED
        
        sw $v0, 0($t0)
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L211:
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -8($fp)
        li $v0, 0
        sw $v0, -12($fp)
        lw $v0, 8($fp)
        sw $v0, -24($fp)
L213:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L215
        nop
        li $v0, 0
        sw $v0, -16($fp)
        lw $v0, -8($fp)
        sw $v0, -28($fp)
L216:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L218
        nop
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_work
        nop
        addiu $sp, $sp, 12
L217:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L216
        nop
L218:
        li $v0, 0
        sw $v0, -16($fp)
        lw $v0, -8($fp)
        sw $v0, -32($fp)
L219:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L221
        nop
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L222
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L222:
L220:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L219
        nop
L221:
        li $v0, 0
        sw $v0, -16($fp)
        lw $v0, -8($fp)
        sw $v0, -36($fp)
L224:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L226
        nop
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L227
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L227:
L225:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L224
        nop
L226:
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L214:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L213
        nop
L215:
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_name:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L229
        nop
        la $v0, s_24
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L229:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L231
        nop
        la $v0, s_25
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L231:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L233
        nop
        la $v0, s_26
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L233:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L235
        nop
        la $v0, s_27
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L235:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L237
        nop
        la $v0, s_28
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L237:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L239
        nop
        la $v0, s_29
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L239:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L241
        nop
        la $v0, s_30
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L241:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 7
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L243
        nop
        la $v0, s_31
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L243:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L245
        nop
        la $v0, s_32
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L245:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 9
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L247
        nop
        la $v0, s_33
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L247:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L249
        nop
        la $v0, s_34
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L249:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 11
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L251
        nop
        la $v0, s_35
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L251:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L253
        nop
        la $v0, s_36
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L253:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L255
        nop
        la $v0, s_37
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L255:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 14
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L257
        nop
        la $v0, s_38
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L257:
        la $v0, s_39
        
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_vt_list:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -20
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -4($fp)
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        sw $v0, -20($fp)
L259:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L261
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_at
        nop
        addiu $sp, $sp, 8
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        lw $v0, 0($v0)
        sw $v0, -16($fp)
        la $v0, s_40
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_4
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_name
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L262
        nop
        la $v0, s_41
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L266
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L266
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 14
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L266:
        beqz $v0, L264
        nop
        la $v0, s_42
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
L264:
L262:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 11
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L267
        nop
        la $v0, s_43
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_putn
        nop
        addiu $sp, $sp, 4
L267:
        jal f_tm_nl
        nop
L260:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L259
        nop
L261:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_puts:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
L269:
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L270
        nop
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, 8($fp)
        j L269
        nop
L270:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_nl:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        li $v0, 13
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_say:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_putn:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L271
        nop
        li $v0, 45
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        lw $v0, 8($fp)
        negu $v0, $v0
        sw $v0, 8($fp)
L271:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L273
        nop
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mflo $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
L273:
        li $v0, 48
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mfhi $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_same:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
L275:
        lw $v0, 12($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L277
        nop
        lw $v0, 12($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L277:
        beqz $v0, L276
        nop
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, 12($fp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, 8($fp)
        j L275
        nop
L276:
        lw $v0, 12($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_length:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        li $v0, 0
        sw $v0, -4($fp)
L278:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L279
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L278
        nop
L279:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_pad:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_length
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, 8($fp)
        sw $v0, -8($fp)
L280:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L282
        nop
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
L281:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L280
        nop
L282:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_put:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L283
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L283:
        la $v0, b_CAB
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        la $t0, g_COUNT
        
        sw $v0, 0($t0)
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_find:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        li $v0, 0
        sw $v0, -4($fp)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        sw $v0, -12($fp)
L285:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L287
        nop
        la $v0, b_CAB
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L288
        nop
        lw $v0, -8($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L288:
L286:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L285
        nop
L287:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_run:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -4
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L290
        nop
        lw $v0, 12($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_44
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L290:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        jalr $v0
        nop
        addiu $sp, $sp, 4
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_hello:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        la $v0, s_45
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_0
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_primes:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -16
        la $v0, s_46
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 2
        sw $v0, -4($fp)
        li $v0, 100
        sw $v0, -16($fp)
L292:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L294
        nop
        li $v0, 2
        sw $v0, -8($fp)
        li $v0, 1
        sw $v0, -12($fp)
L295:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
        beqz $v0, L296
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mfhi $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L297
        nop
        li $v0, 0
        sw $v0, -12($fp)
        j L296
        nop
L297:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L295
        nop
L296:
        lw $v0, -12($fp)
        beqz $v0, L299
        nop
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
L299:
L293:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L292
        nop
L294:
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_fib:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -20
        la $v0, s_47
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        sw $v0, -4($fp)
        li $v0, 1
        sw $v0, -8($fp)
        li $v0, 0
        sw $v0, -12($fp)
        li $v0, 23
        sw $v0, -20($fp)
L301:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L303
        nop
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        lw $v0, -8($fp)
        sw $v0, -4($fp)
        lw $v0, -16($fp)
        sw $v0, -8($fp)
L302:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L301
        nop
L303:
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_total:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        li $v0, 0
        sw $v0, -4($fp)
        li $v0, 1
        sw $v0, -8($fp)
        li $v0, 101
        sw $v0, -12($fp)
L304:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L306
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L305:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L304
        nop
L306:
        la $v0, s_48
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_move:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L307
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L307:
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_move
        nop
        addiu $sp, $sp, 16
        la $t0, g_MOVES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        la $t0, g_MOVES
        
        sw $v0, 0($t0)
        lw $v0, 20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_move
        nop
        addiu $sp, $sp, 16
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_hanoi:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        li $v0, 0
        la $t0, g_MOVES
        
        sw $v0, 0($t0)
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_move
        nop
        addiu $sp, $sp, 16
        la $v0, s_49
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $t0, g_MOVES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_50
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_sort:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -28
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L309
        nop
        la $v0, s_51
        
        sw $v0, 8($fp)
L309:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_length
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 31
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L311
        nop
        li $v0, 31
        sw $v0, -4($fp)
L311:
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        sw $v0, -20($fp)
L313:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L315
        nop
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L314:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L313
        nop
L315:
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        sw $v0, -24($fp)
L316:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L318
        nop
        li $v0, 0
        sw $v0, -12($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -28($fp)
L319:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L321
        nop
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L322
        nop
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        sw $v0, -16($fp)
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L322:
L320:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L319
        nop
L321:
L317:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L316
        nop
L318:
        la $v0, s_52
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, b_WORK
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_53
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_bits:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -16
        li $v0, 7
        sw $v0, -4($fp)
        li $v0, -6
        sw $v0, -8($fp)
        li $v0, 12
        sw $v0, -12($fp)
        li $v0, 30000
        sw $v0, -16($fp)
        la $v0, s_54
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_55
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_56
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sllv $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_57
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 9
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        srav $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_58
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mflo $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_59
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        div $zero, $v1, $v0
        mfhi $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_60
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_61
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        not $v0, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_echo:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_room:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L324
        nop
        la $v0, s_62
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L324:
        jal f_tm_largest
        nop
        sw $v0, -4($fp)
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L326
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_holds
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
        la $t0, g_OWNER
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_may
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L328
        nop
        la $t0, g_OWNER
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_may
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
L328:
L326:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 64
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L330
        nop
        la $v0, s_63
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L330:
        la $v0, s_64
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_66
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_hexin:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -16
        li $v0, 0
        sw $v0, -4($fp)
        li $v0, 0
        sw $v0, -8($fp)
L332:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L333
        nop
        jal f___getc
        nop
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L334
        nop
        j L332
        nop
L334:
        li $v0, -1
        sw $v0, -16($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 48
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L338
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 57
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L338:
        beqz $v0, L336
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 48
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L337
        nop
L336:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 97
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L341
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 102
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L341:
        beqz $v0, L339
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 87
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L340
        nop
L339:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 65
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L344
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 70
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L344:
        beqz $v0, L342
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 55
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L343
        nop
L342:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 46
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L345
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L345:
L343:
L340:
L337:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L347
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
L347:
        j L332
        nop
L333:
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_load:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -36
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L349
        nop
        jal f_room
        nop
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L349:
        li $v0, 40
        sw $v0, -4($fp)
        la $v0, s_67
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        sw $v0, -8($fp)
L351:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L352
        nop
        jal f_hexin
        nop
        sw $v0, -28($fp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L353
        nop
        la $v0, s_68
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L353:
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L351
        nop
L352:
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -12($fp)
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        sw $v0, -16($fp)
        la $v0, b_HEADBUF
        
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 79
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L355
        nop
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 77
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L355
        nop
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 83
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L355
        nop
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 65
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L355:
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        beqz $v0, L356
        nop
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L356
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L356
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L356
        nop
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L356:
        sw $v0, -20($fp)
        li $v0, 0
        sw $v0, -24($fp)
        lw $v0, -20($fp)
        beqz $v0, L357
        nop
        la $t0, g_OWNER
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -24($fp)
L357:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L359
        nop
        li $v0, 0
        sw $v0, -32($fp)
        lw $v0, -4($fp)
        sw $v0, -36($fp)
L361:
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L363
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_HEADBUF
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -32($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lbu $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L362:
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -32($fp)
        j L361
        nop
L363:
L359:
L364:
        jal f_hexin
        nop
        sw $v0, -28($fp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L366
        nop
        j L365
        nop
L366:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L370
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L370:
        beqz $v0, L368
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L368:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L364
        nop
L365:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L373
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L373:
        beqz $v0, L371
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L374
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_take
        nop
        addiu $sp, $sp, 4
L374:
        la $v0, s_69
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L371:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_lock
        nop
        addiu $sp, $sp, 4
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 24
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 28
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $t0, g_OWNER
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        la $t0, g_OWNER
        
        sw $v0, 0($t0)
        la $v0, s_70
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_71
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_72
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_drop:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -20
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L376
        nop
        la $v0, s_73
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L376:
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L378
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
L378:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L380
        nop
        la $v0, s_74
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L380:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_leave
        nop
        addiu $sp, $sp, 4
        la $v0, b_CAB
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
L382:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L383
        nop
        li $v0, 0
        sw $v0, -16($fp)
        li $v0, 5
        sw $v0, -20($fp)
L384:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L386
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L385:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L384
        nop
L386:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L382
        nop
L383:
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        la $t0, g_COUNT
        
        sw $v0, 0($t0)
        la $v0, s_75
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_trial:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -24
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L387
        nop
        la $v0, s_76
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L387:
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 100
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -4($fp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1000
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -8($fp)
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 64
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -12($fp)
        la $v0, s_77
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_tm_list
        nop
        la $v0, s_78
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_79
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 9
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_hand
        nop
        addiu $sp, $sp, 8
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_whose
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_80
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_81
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_free
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L389
        nop
        la $v0, s_82
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L390
        nop
L389:
        la $v0, s_83
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
L390:
        la $v0, s_84
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_end_call
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_85
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_86
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -16($fp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -20($fp)
        jal f_tm_largest
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_inside
        nop
        addiu $sp, $sp, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 40
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -24($fp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        jal f_tm_check
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_87
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 23886
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 229
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_leave
        nop
        addiu $sp, $sp, 4
        li $v0, 9
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_leave
        nop
        addiu $sp, $sp, 4
        la $v0, s_88
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_check
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_89
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_tm_list
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_circuits:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -44
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L391
        nop
        la $v0, s_90
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L391:
        la $v0, s_91
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_new
        nop
        addiu $sp, $sp, 8
        sw $v0, -4($fp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_list
        nop
        addiu $sp, $sp, 4
        la $v0, s_92
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_93
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        la $v0, s_94
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_95
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_new
        nop
        addiu $sp, $sp, 8
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        la $v0, s_96
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_get
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -12($fp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -16($fp)
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -20($fp)
        li $v0, 0
        sw $v0, -24($fp)
        li $v0, 8
        sw $v0, -40($fp)
L393:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -40($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L395
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 255
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sw $v0, 0($v1)
L394:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -24($fp)
        j L393
        nop
L395:
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_new
        nop
        addiu $sp, $sp, 8
        sw $v0, -28($fp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        li $v0, 0
        sw $v0, -32($fp)
        li $v0, 0
        sw $v0, -24($fp)
        li $v0, 8
        sw $v0, -44($fp)
L396:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -44($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L398
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L399
        nop
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -32($fp)
L399:
L397:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -24($fp)
        j L396
        nop
L398:
        la $v0, s_97
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_98
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -20($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_99
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 28
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_100
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 9
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        la $v0, s_101
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L401
        nop
        la $v0, s_102
        
        j L402
        nop
L401:
        la $v0, s_103
        
L402:
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_set
        nop
        addiu $sp, $sp, 20
        la $v0, s_104
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L403
        nop
        la $v0, s_102
        
        j L404
        nop
L403:
        la $v0, s_103
        
L404:
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 3
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_give
        nop
        addiu $sp, $sp, 20
        sw $v0, -36($fp)
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_put
        nop
        addiu $sp, $sp, 12
        la $v0, s_105
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -28($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_vt_run
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L405
        nop
        la $v0, s_102
        
        j L406
        nop
L405:
        la $v0, s_103
        
L406:
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 7
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_leave
        nop
        addiu $sp, $sp, 4
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_leave
        nop
        addiu $sp, $sp, 4
        la $v0, s_106
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        jal f_tm_check
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_107
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_listing:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        li $v0, 0
        sw $v0, -4($fp)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        sw $v0, -12($fp)
L407:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L409
        nop
        la $v0, b_CAB
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        la $v0, s_40
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_pad
        nop
        addiu $sp, $sp, 8
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 6
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_pad
        nop
        addiu $sp, $sp, 8
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
L408:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L407
        nop
L409:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_selftest:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        la $v0, s_108
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        sw $v0, -4($fp)
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        sw $v0, -12($fp)
L410:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L412
        nop
        la $v0, b_CAB
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 5
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        mul $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L415
        nop
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_109
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L415:
        beqz $v0, L413
        nop
        la $v0, s_40
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_pad
        nop
        addiu $sp, $sp, 8
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_110
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_run
        nop
        addiu $sp, $sp, 8
L413:
L411:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L410
        nop
L412:
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_readline:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -8
        li $v0, 0
        sw $v0, -4($fp)
L416:
        jal f___getc
        nop
        sw $v0, -8($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L418
        nop
        j L416
        nop
L418:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L420
        nop
        j L417
        nop
L420:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L424
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 127
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L424:
        beqz $v0, L422
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L425
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -4($fp)
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
        li $v0, 8
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
L425:
        j L416
        nop
L422:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L429
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 78
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L429:
        beqz $v0, L427
        nop
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
L427:
        j L416
        nop
L417:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        jal f_nl
        nop
        lw $v0, -4($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_command:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        addiu $sp, $sp, -12
        la $v0, b_LINE
        
        sw $v0, -4($fp)
L430:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L432
        nop
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L432:
        beqz $v0, L431
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L430
        nop
L431:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L433
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L435:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L436
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L435
        nop
L436:
L433:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L437
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L437:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_111
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L439
        nop
        la $v0, s_112
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_114
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_115
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_116
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_117
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_118
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_119
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_120
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_121
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_122
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_123
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_124
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L439:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_125
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L441
        nop
        jal f_listing
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L441:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_126
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L443
        nop
        jal f_selftest
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L443:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_127
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L445
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L445:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_128
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L447
        nop
        jal f_room
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L447:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_129
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L449
        nop
        jal f_load
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L449:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_130
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L451
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_drop
        nop
        addiu $sp, $sp, 4
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L451:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_131
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L453
        nop
        jal f_tm_list
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L453:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_132
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L455
        nop
        jal f_tm_check
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_107
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L455:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_133
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L457
        nop
        jal f_trial
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L457:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_134
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L459
        nop
        jal f_circuits
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L459:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_135
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        bnez $v0, L463
        nop
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_136
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
L463:
        beqz $v0, L461
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L464
        nop
        la $v0, s_73
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L465
        nop
L464:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_136
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L466
        nop
        la $v0, s_137
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_138
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_139
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L467
        nop
L466:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L468
        nop
        la $v0, s_140
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L469
        nop
L468:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 12
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
L469:
L467:
L465:
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L461:
        la $v0, b_LINE
        
        sw $v0, -8($fp)
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_141
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L470
        nop
        lw $v0, -4($fp)
        sw $v0, -8($fp)
L472:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L474
        nop
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L474:
        beqz $v0, L473
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L472
        nop
L473:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L475
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L475:
L470:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_find
        nop
        addiu $sp, $sp, 4
        sw $v0, -12($fp)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L477
        nop
        la $v0, s_142
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L477:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_run
        nop
        addiu $sp, $sp, 8
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
f_main:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        la $v0, s_143
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_144
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_145
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_146
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_147
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_144
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_148
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_149
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_150
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_152
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_hello
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_153
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_154
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_primes
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_155
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_156
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_fib
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_157
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_158
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_total
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_159
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_160
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_hanoi
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_161
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_162
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_sort
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_163
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_164
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_bits
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_109
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_151
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_165
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, f_echo
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        jal f_nl
        nop
        la $v0, b_SLOTS
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lui $v0, 0x4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_start
        nop
        addiu $sp, $sp, 8
        la $v0, s_166
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_0
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_167
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_168
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_169
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $t0, g_TM_BYTES
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_170
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_selftest
        nop
L479:
        la $v0, s_171
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        jal f_readline
        nop
        jal f_command
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L481
        nop
        j L480
        nop
L481:
        j L479
        nop
L480:
        la $v0, s_172
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j halted
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
        .balign 8
s_0:
        .ascii "MIPS32 (little-endian)"; .byte 0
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
b_CAB: .skip 320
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
