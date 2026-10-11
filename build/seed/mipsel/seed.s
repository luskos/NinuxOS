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
L60:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L62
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
        la $v0, s_20
        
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
L61:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L60
        nop
L62:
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
        la $v0, s_21
        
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
L63:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        lw $v0, -12($fp)
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        beqz $v0, L65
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
        beqz $v0, L68
        nop
        lw $v0, -8($fp)
        lw $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_22
        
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
L68:
        beqz $v0, L66
        nop
        la $v0, s_20
        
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
        la $v0, s_23
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_run
        nop
        addiu $sp, $sp, 8
L66:
L64:
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L63
        nop
L65:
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
L69:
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
        beqz $v0, L71
        nop
        j L69
        nop
L71:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 13
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L73
        nop
        j L70
        nop
L73:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 8
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L77
        nop
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 127
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L77:
        beqz $v0, L75
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v0, $v1
        beqz $v0, L78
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
L78:
        j L69
        nop
L75:
        lw $v0, -8($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L82
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 78
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        slt $v0, $v1, $v0
L82:
        beqz $v0, L80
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
L80:
        j L69
        nop
L70:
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
L83:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L85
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
L85:
        beqz $v0, L84
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L83
        nop
L84:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L86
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
L88:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L89
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L88
        nop
L89:
L86:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L90
        nop
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L90:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_24
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L92
        nop
        la $v0, s_25
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_26
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_27
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_28
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_29
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        la $v0, s_30
        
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
L92:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_31
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L94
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
L94:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_32
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L96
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
L96:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_33
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L98
        nop
        li $v0, 0
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L98:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_34
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        bnez $v0, L102
        nop
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_35
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
L102:
        beqz $v0, L100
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
        beqz $v0, L103
        nop
        la $v0, s_36
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L104
        nop
L103:
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_35
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L105
        nop
        la $v0, s_37
        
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
        la $v0, s_38
        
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
        la $v0, s_39
        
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
        j L106
        nop
L105:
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
        beqz $v0, L107
        nop
        la $v0, s_40
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        j L108
        nop
L107:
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
L108:
L106:
L104:
        li $v0, 1
        move $sp, $fp
        lw $fp, 0($sp)
        lw $t0, 4($sp)
        move $ra, $t0
        addiu $sp, $sp, 8
        jr $ra
        nop
L100:
        la $v0, b_LINE
        
        sw $v0, -8($fp)
        la $v0, b_LINE
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_41
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_same
        nop
        addiu $sp, $sp, 8
        beqz $v0, L109
        nop
        lw $v0, -4($fp)
        sw $v0, -8($fp)
L111:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L113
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
L113:
        beqz $v0, L112
        nop
        lw $v0, -4($fp)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 1
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        addu $v0, $v1, $v0
        sw $v0, -4($fp)
        j L111
        nop
L112:
        lw $v0, -4($fp)
        lbu $v0, 0($v0)
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 32
        lw $v1, 0($sp)
        addiu $sp, $sp, 4
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L114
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
L114:
L109:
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
        beqz $v0, L116
        nop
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
L116:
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
        la $v0, s_43
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_44
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_45
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_46
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_47
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_44
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_48
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_49
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        li $v0, 0
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_put
        nop
        addiu $sp, $sp, 20
        la $v0, s_50
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_52
        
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
        la $v0, s_53
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_54
        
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
        la $v0, s_55
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_56
        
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
        la $v0, s_57
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_58
        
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
        la $v0, s_59
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_60
        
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
        la $v0, s_61
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_62
        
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
        la $v0, s_63
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_64
        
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
        la $v0, s_22
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_51
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        la $v0, s_65
        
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
        la $v0, s_66
        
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
        la $v0, s_67
        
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
        la $v0, s_68
        
        addiu $sp, $sp, -4
        sw $v0, 0($sp)
        jal f_say
        nop
        addiu $sp, $sp, 4
        jal f_selftest
        nop
L118:
        la $v0, s_69
        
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
        beqz $v0, L120
        nop
        j L119
        nop
L120:
        j L118
        nop
L119:
        la $v0, s_70
        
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
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
