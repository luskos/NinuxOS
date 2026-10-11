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
f_puts:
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
        beqz $v0, L7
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
L7:
        lw $v0, 8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 10
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L9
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
L9:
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
L11:
        lw $v0, 12($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L13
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
L13:
        beqz $v0, L12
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
        j L11
        nop
L12:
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
L14:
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
        beqz $v0, L15
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L14
        nop
L15:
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
L16:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L18
        nop
        li $v0, 32
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f___putc
        nop
        addiu $sp, $sp, 4
L17:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L16
        nop
L18:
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
        beqz $v0, L19
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L19:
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
L21:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L23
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
        beqz $v0, L24
        nop
        lw $v0, -8($fp)
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L24:
L22:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L21
        nop
L23:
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
        beqz $v0, L26
        nop
        lw $v0, 12($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, s_1
        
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
L26:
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
        la $v0, s_2
        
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
        la $v0, s_3
        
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
        la $v0, s_4
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        li $v0, 2
        sw $v0, -4($fp)
        li $v0, 100
        sw $v0, -16($fp)
L28:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L30
        nop
        li $v0, 2
        sw $v0, -8($fp)
        li $v0, 1
        sw $v0, -12($fp)
L31:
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
        beqz $v0, L32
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
        beqz $v0, L33
        nop
        li $v0, 0
        sw $v0, -12($fp)
        j L32
        nop
L33:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L31
        nop
L32:
        lw $v0, -12($fp)
        beqz $v0, L35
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
L35:
L29:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L28
        nop
L30:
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
        la $v0, s_5
        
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
L37:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L39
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
L38:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L37
        nop
L39:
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
L40:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L42
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
L41:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L40
        nop
L42:
        la $v0, s_6
        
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
        beqz $v0, L43
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L43:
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
        la $v0, s_7
        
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
        la $v0, s_8
        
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
        beqz $v0, L45
        nop
        la $v0, s_9
        
        sw $v0, 8($fp)
L45:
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
        beqz $v0, L47
        nop
        li $v0, 31
        sw $v0, -4($fp)
L47:
        li $v0, 0
        sw $v0, -8($fp)
        lw $v0, -4($fp)
        sw $v0, -20($fp)
L49:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L51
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
L50:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L49
        nop
L51:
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
L52:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -24($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L54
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
L55:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L57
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
        beqz $v0, L58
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
L58:
L56:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L55
        nop
L57:
L53:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -8($fp)
        j L52
        nop
L54:
        la $v0, s_10
        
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
        la $v0, s_11
        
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
        la $v0, s_12
        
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
        la $v0, s_13
        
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
        la $v0, s_14
        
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
        la $v0, s_15
        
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
        la $v0, s_16
        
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
        la $v0, s_17
        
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
        la $v0, s_18
        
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
        la $v0, s_19
        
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
        la $v0, s_3
        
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
f_free_place:
        addiu $sp, $sp, -8
        move $t0, $ra
        sw $t0, 4($sp)
        sw $fp, 0($sp)
        move $fp, $sp
        la $v0, b_SLOTS
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $t0, g_USED
        
        lw $v0, 0($t0)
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
        lui $v0, 0x4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 256
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L60
        nop
        la $v0, s_20
        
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
L60:
        la $v0, s_21
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        jal f_free_place
        nop
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        la $v0, b_SLOTS
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lui $v0, 0x4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_free_place
        nop
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_23
        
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
L62:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 2
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L63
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
        beqz $v0, L64
        nop
        j L62
        nop
L64:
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
        beqz $v0, L68
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 57
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L68:
        beqz $v0, L66
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 48
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L67
        nop
L66:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 97
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L71
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 102
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L71:
        beqz $v0, L69
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 87
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L70
        nop
L69:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 65
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L74
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 70
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L74:
        beqz $v0, L72
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 55
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        sw $v0, -16($fp)
        j L73
        nop
L72:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 46
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L75
        nop
        li $v0, -1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L75:
L73:
L70:
L67:
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L77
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
L77:
        j L62
        nop
L63:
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
        addiu $sp, $sp, -28
        lui $v0, 0x4
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 256
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L79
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
L79:
        jal f_free_place
        nop
        sw $v0, -4($fp)
        li $v0, 40
        sw $v0, -8($fp)
        la $v0, s_24
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        li $v0, 0
        sw $v0, -12($fp)
L81:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L82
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
        beqz $v0, L83
        nop
        la $v0, s_25
        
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
L83:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L81
        nop
L82:
        lw $v0, -4($fp)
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
        sw $v0, -16($fp)
        lw $v0, -4($fp)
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
        sw $v0, -20($fp)
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 79
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L85
        nop
        lw $v0, -4($fp)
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
        beqz $v0, L85
        nop
        lw $v0, -4($fp)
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
        beqz $v0, L85
        nop
        lw $v0, -4($fp)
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
        beqz $v0, L85
        nop
        lw $v0, -4($fp)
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
L85:
        sw $v0, -24($fp)
        lw $v0, -24($fp)
        beqz $v0, L86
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
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L86
        nop
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -8($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        lw $v0, -20($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_SLOTS
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lui $v0, 0x4
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -4($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        la $t0, g_COUNT
        
        lw $v0, 0($t0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 16
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L86:
        sw $v0, -24($fp)
L87:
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
        beqz $v0, L89
        nop
        j L88
        nop
L89:
        lw $v0, -24($fp)
        beqz $v0, L93
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L93:
        beqz $v0, L91
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -28($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
L91:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L87
        nop
L88:
        lw $v0, -24($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L96
        nop
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -16($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L96:
        beqz $v0, L94
        nop
        la $v0, s_26
        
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
L94:
L97:
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L98
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        sb $v0, 0($v1)
        lw $v0, -12($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -12($fp)
        j L97
        nop
L98:
        lw $v0, -4($fp)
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
        lw $v0, -4($fp)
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
        lw $v0, -4($fp)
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
        lw $v0, -4($fp)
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
        lw $v0, -4($fp)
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
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -20($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, b_SLOTS
        
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        subu $v0, $v1, $v0
        la $t0, g_USED
        
        sw $v0, 0($t0)
        la $v0, s_27
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -4($fp)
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
        la $v0, s_28
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_puts
        nop
        addiu $sp, $sp, 4
        lw $v0, -16($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_putn
        nop
        addiu $sp, $sp, 4
        la $v0, s_29
        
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
L99:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L101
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
        la $v0, s_30
        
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
L100:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L99
        nop
L101:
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
        la $v0, s_31
        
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
L102:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L104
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
        beqz $v0, L107
        nop
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_32
        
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
L107:
        beqz $v0, L105
        nop
        la $v0, s_30
        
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
        la $v0, s_33
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_run
        nop
        addiu $sp, $sp, 8
L105:
L103:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L102
        nop
L104:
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
L108:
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
        beqz $v0, L110
        nop
        j L108
        nop
L110:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L112
        nop
        j L109
        nop
L112:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L116
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 127
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L116:
        beqz $v0, L114
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L117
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
L117:
        j L108
        nop
L114:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L121
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 78
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L121:
        beqz $v0, L119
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
L119:
        j L108
        nop
L109:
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
L122:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L124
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
L124:
        beqz $v0, L123
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L122
        nop
L123:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L125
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
L127:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L128
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L127
        nop
L128:
L125:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L129
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L129:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_34
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L131
        nop
        la $v0, s_35
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_36
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_37
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_38
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_39
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_40
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_41
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_42
        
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
L131:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_43
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L133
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
L133:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_44
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L135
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
L135:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_45
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L137
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L137:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_46
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L139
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
L139:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_47
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L141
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
L141:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_48
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        bnez $v0, L145
        nop
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_49
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
L145:
        beqz $v0, L143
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
        beqz $v0, L146
        nop
        la $v0, s_50
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L147
        nop
L146:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_49
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L148
        nop
        la $v0, s_51
        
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
        la $v0, s_52
        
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
        la $v0, s_53
        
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
        j L149
        nop
L148:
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
        beqz $v0, L150
        nop
        la $v0, s_54
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L151
        nop
L150:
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
L151:
L149:
L147:
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L143:
        la $v0, b_LINE
        
        sw $v0, -8($fp)
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_55
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L152
        nop
        lw $v0, -4($fp)
        sw $v0, -8($fp)
L154:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L156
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
L156:
        beqz $v0, L155
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L154
        nop
L155:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L157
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
L157:
L152:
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
        beqz $v0, L159
        nop
        la $v0, s_56
        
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
L159:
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
        la $v0, s_57
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_58
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_59
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_60
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_61
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_58
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_62
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_63
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_64
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_66
        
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
        la $v0, s_67
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_68
        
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
        la $v0, s_69
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_70
        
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
        la $v0, s_71
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_72
        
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
        la $v0, s_73
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_74
        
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
        la $v0, s_75
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_76
        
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
        la $v0, s_77
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_78
        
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
        la $v0, s_32
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_79
        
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
        la $v0, s_80
        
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
        la $v0, s_81
        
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
        la $v0, s_82
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_selftest
        nop
L161:
        la $v0, s_83
        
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
        beqz $v0, L163
        nop
        j L162
        nop
L163:
        j L161
        nop
L162:
        la $v0, s_84
        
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
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
