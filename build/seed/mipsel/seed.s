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
f_puts:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
L141:
        lw $v0, 8($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L142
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
        j L141
        nop
L142:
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
        beqz $v0, L143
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
L143:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L145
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
L145:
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
L147:
        lw $v0, 12($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L149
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
L149:
        beqz $v0, L148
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
        j L147
        nop
L148:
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
L150:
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
        beqz $v0, L151
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L150
        nop
L151:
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
L152:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L154
        nop
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
L153:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L152
        nop
L154:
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
        beqz $v0, L155
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L155:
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
L157:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L159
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
        beqz $v0, L160
        nop
        lw $v0, -8($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L160:
L158:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L157
        nop
L159:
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
        beqz $v0, L162
        nop
        lw $v0, 12($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_24
        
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
L162:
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
        la $v0, s_25
        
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
        la $v0, s_26
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 2
        sw $v0, -4($fp)
        li $v0, 100
        sw $v0, -16($fp)
L164:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L166
        nop
        li $v0, 2
        sw $v0, -8($fp)
        li $v0, 1
        sw $v0, -12($fp)
L167:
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
        beqz $v0, L168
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
        beqz $v0, L169
        nop
        li $v0, 0
        sw $v0, -12($fp)
        j L168
        nop
L169:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L167
        nop
L168:
        lw $v0, -12($fp)
        beqz $v0, L171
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
L171:
L165:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L164
        nop
L166:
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
        la $v0, s_27
        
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
L173:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L175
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
L174:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L173
        nop
L175:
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
L176:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L178
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L177:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L176
        nop
L178:
        la $v0, s_28
        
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
        beqz $v0, L179
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L179:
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
        la $v0, s_29
        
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
        la $v0, s_30
        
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
        beqz $v0, L181
        nop
        la $v0, s_31
        
        sw $v0, 8($fp)
L181:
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
        beqz $v0, L183
        nop
        li $v0, 31
        sw $v0, -4($fp)
L183:
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        sw $v0, -20($fp)
L185:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L187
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
L186:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L185
        nop
L187:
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
L188:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L190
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
L191:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L193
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
        beqz $v0, L194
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
L194:
L192:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L191
        nop
L193:
L189:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L188
        nop
L190:
        la $v0, s_32
        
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
        la $v0, s_33
        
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
        la $v0, s_34
        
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
        la $v0, s_35
        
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
        la $v0, s_36
        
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
        la $v0, s_37
        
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
        la $v0, s_38
        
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
        la $v0, s_39
        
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
        la $v0, s_40
        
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
        la $v0, s_41
        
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
        beqz $v0, L196
        nop
        la $v0, s_42
        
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
L196:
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
        beqz $v0, L198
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
        beqz $v0, L200
        nop
        la $t0, g_OWNER
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_may
        nop
        addiu $sp, $sp, 4
        sw $v0, -8($fp)
L200:
L198:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 64
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L202
        nop
        la $v0, s_43
        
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
L202:
        la $v0, s_44
        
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
        la $v0, s_45
        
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
        la $v0, s_46
        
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
L204:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L205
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
        beqz $v0, L206
        nop
        j L204
        nop
L206:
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
        beqz $v0, L210
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 57
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L210:
        beqz $v0, L208
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 48
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L209
        nop
L208:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 97
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L213
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 102
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L213:
        beqz $v0, L211
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 87
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L212
        nop
L211:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 65
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L216
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 70
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L216:
        beqz $v0, L214
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 55
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L215
        nop
L214:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 46
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L217
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L217:
L215:
L212:
L209:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L219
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
L219:
        j L204
        nop
L205:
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
        beqz $v0, L221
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
L221:
        li $v0, 40
        sw $v0, -4($fp)
        la $v0, s_47
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        sw $v0, -8($fp)
L223:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L224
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
        beqz $v0, L225
        nop
        la $v0, s_48
        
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
L225:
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
        j L223
        nop
L224:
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
        beqz $v0, L227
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
        beqz $v0, L227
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
        beqz $v0, L227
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
L227:
        sw $v0, -20($fp)
        lw $v0, -20($fp)
        beqz $v0, L228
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
        beqz $v0, L228
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L228
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L228
        nop
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L228:
        sw $v0, -20($fp)
        li $v0, 0
        sw $v0, -24($fp)
        lw $v0, -20($fp)
        beqz $v0, L229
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
L229:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L231
        nop
        li $v0, 0
        sw $v0, -32($fp)
        lw $v0, -4($fp)
        sw $v0, -36($fp)
L233:
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -36($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L235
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
L234:
        lw $v0, -32($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -32($fp)
        j L233
        nop
L235:
L231:
L236:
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
        beqz $v0, L238
        nop
        j L237
        nop
L238:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L242
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L242:
        beqz $v0, L240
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
L240:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L236
        nop
L237:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L245
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L245:
        beqz $v0, L243
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L246
        nop
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_tm_take
        nop
        addiu $sp, $sp, 4
L246:
        la $v0, s_49
        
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
L243:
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
        la $v0, s_50
        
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
        la $v0, s_51
        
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
        la $v0, s_52
        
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
        beqz $v0, L248
        nop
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
L248:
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
        beqz $v0, L250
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
L250:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L252
        nop
        la $v0, s_54
        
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
L252:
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
L254:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L255
        nop
        li $v0, 0
        sw $v0, -16($fp)
        li $v0, 5
        sw $v0, -20($fp)
L256:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L258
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
L257:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L256
        nop
L258:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 20
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L254
        nop
L255:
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
        la $v0, s_55
        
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
        beqz $v0, L259
        nop
        la $v0, s_56
        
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
L259:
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
        la $v0, s_57
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_tm_list
        nop
        la $v0, s_58
        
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
        la $v0, s_59
        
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
        la $v0, s_60
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_61
        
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
        beqz $v0, L261
        nop
        la $v0, s_62
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L262
        nop
L261:
        la $v0, s_63
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
L262:
        la $v0, s_64
        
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
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_66
        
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
        la $v0, s_67
        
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
        la $v0, s_68
        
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
        la $v0, s_69
        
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
L263:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L265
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
        la $v0, s_70
        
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
L264:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L263
        nop
L265:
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
        la $v0, s_71
        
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
L266:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L268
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
        beqz $v0, L271
        nop
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_72
        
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
L271:
        beqz $v0, L269
        nop
        la $v0, s_70
        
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
        la $v0, s_73
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_run
        nop
        addiu $sp, $sp, 8
L269:
L267:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L266
        nop
L268:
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
L272:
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
        beqz $v0, L274
        nop
        j L272
        nop
L274:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L276
        nop
        j L273
        nop
L276:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L280
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 127
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L280:
        beqz $v0, L278
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L281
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
L281:
        j L272
        nop
L278:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L285
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 78
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L285:
        beqz $v0, L283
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
L283:
        j L272
        nop
L273:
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
L286:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L288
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
L288:
        beqz $v0, L287
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L286
        nop
L287:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L289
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
L291:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L292
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L291
        nop
L292:
L289:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L293
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L293:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_74
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L295
        nop
        la $v0, s_75
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_76
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_77
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_78
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_79
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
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
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_82
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_83
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_84
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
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
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L295:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_87
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L297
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
L297:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_88
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L299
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
L299:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_89
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L301
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L301:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_90
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L303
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
L303:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_91
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L305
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
L305:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_92
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L307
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
L307:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_93
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L309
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
L309:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_94
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L311
        nop
        jal f_tm_check
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_95
        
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
L311:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_96
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L313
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
L313:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_97
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        bnez $v0, L317
        nop
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_98
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
L317:
        beqz $v0, L315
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
        beqz $v0, L318
        nop
        la $v0, s_53
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L319
        nop
L318:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_98
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L320
        nop
        la $v0, s_99
        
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
        la $v0, s_100
        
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
        la $v0, s_101
        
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
        j L321
        nop
L320:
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
        beqz $v0, L322
        nop
        la $v0, s_102
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L323
        nop
L322:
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
L323:
L321:
L319:
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L315:
        la $v0, b_LINE
        
        sw $v0, -8($fp)
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_103
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L324
        nop
        lw $v0, -4($fp)
        sw $v0, -8($fp)
L326:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L328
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
L328:
        beqz $v0, L327
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L326
        nop
L327:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L329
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
L329:
L324:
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
        beqz $v0, L331
        nop
        la $v0, s_104
        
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
L331:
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
        la $v0, s_105
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_106
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_107
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_108
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_109
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_106
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_110
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_111
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_112
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_114
        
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
        la $v0, s_115
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_116
        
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
        la $v0, s_117
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_118
        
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
        la $v0, s_119
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_120
        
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
        la $v0, s_121
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_122
        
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
        la $v0, s_123
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_124
        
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
        la $v0, s_125
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_126
        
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
        la $v0, s_72
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_113
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_127
        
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
        la $v0, s_128
        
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
        la $v0, s_129
        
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
        la $v0, s_130
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_131
        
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
        la $v0, s_132
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_selftest
        nop
L333:
        la $v0, s_133
        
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
        beqz $v0, L335
        nop
        j L334
        nop
L335:
        j L333
        nop
L334:
        la $v0, s_134
        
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
