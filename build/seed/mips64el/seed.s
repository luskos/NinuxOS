# Seed.asmo for MIPS64 (little-endian)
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
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        jal f_main
        nop
        j halted
        nop
f___putc:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
L1:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3fd
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        and $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L2
        nop
        j L1
        nop
L2:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3f8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f___getc:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        lui $v0, 0xb800
        ori $v0, $v0, 0x3fd
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        and $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L3
        nop
        li $v0, -1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L3:
        lui $v0, 0xb800
        ori $v0, $v0, 0x3f8
        lbu $v0, 0($v0)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_puts:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
L5:
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L6
        nop
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, 16($fp)
        j L5
        nop
L6:
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_nl:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        li $v0, 13
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        li $v0, 10
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_say:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_putn:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L7
        nop
        li $v0, 45
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        ld $v0, 16($fp)
        negu $v0, $v0
        sd $v0, 16($fp)
L7:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L9
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
L9:
        li $v0, 48
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mfhi $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_same:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
L11:
        ld $v0, 24($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L13
        nop
        ld $v0, 24($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L13:
        beqz $v0, L12
        nop
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, 24($fp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, 16($fp)
        j L11
        nop
L12:
        ld $v0, 24($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_length:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        li $v0, 0
        sd $v0, -8($fp)
L14:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L15
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L14
        nop
L15:
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_pad:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_length
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, 16($fp)
        sd $v0, -16($fp)
L16:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L18
        nop
        li $v0, 32
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
L17:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L16
        nop
L18:
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_put:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L19
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L19:
        la $v0, b_CAB
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 5
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 48($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        la $t0, g_COUNT
        
        sd $v0, 0($t0)
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_find:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -24
        li $v0, 0
        sd $v0, -8($fp)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        sd $v0, -24($fp)
L21:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L23
        nop
        la $v0, b_CAB
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 5
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        ld $v0, -16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L24
        nop
        ld $v0, -16($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L24:
L22:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L21
        nop
L23:
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_run:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L26
        nop
        ld $v0, 24($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_1
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L26:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        jalr $v0
        nop
        daddiu $sp, $sp, 8
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_hello:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        la $v0, s_2
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_0
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_3
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_primes:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -32
        la $v0, s_4
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 2
        sd $v0, -8($fp)
        li $v0, 100
        sd $v0, -32($fp)
L28:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L30
        nop
        li $v0, 2
        sd $v0, -16($fp)
        li $v0, 1
        sd $v0, -24($fp)
L31:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
        beqz $v0, L32
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mfhi $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L33
        nop
        li $v0, 0
        sd $v0, -24($fp)
        j L32
        nop
L33:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L31
        nop
L32:
        ld $v0, -24($fp)
        beqz $v0, L35
        nop
        li $v0, 32
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
L35:
L29:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L28
        nop
L30:
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_fib:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -40
        la $v0, s_5
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        sd $v0, -8($fp)
        li $v0, 1
        sd $v0, -16($fp)
        li $v0, 0
        sd $v0, -24($fp)
        li $v0, 23
        sd $v0, -40($fp)
L37:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L39
        nop
        li $v0, 32
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -32($fp)
        ld $v0, -16($fp)
        sd $v0, -8($fp)
        ld $v0, -32($fp)
        sd $v0, -16($fp)
L38:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L37
        nop
L39:
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_total:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -24
        li $v0, 0
        sd $v0, -8($fp)
        li $v0, 1
        sd $v0, -16($fp)
        li $v0, 101
        sd $v0, -24($fp)
L40:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L42
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
L41:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L40
        nop
L42:
        la $v0, s_6
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        jal f_nl
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_move:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L43
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L43:
        ld $v0, 40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_move
        nop
        daddiu $sp, $sp, 32
        la $t0, g_MOVES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        la $t0, g_MOVES
        
        sd $v0, 0($t0)
        ld $v0, 40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_move
        nop
        daddiu $sp, $sp, 32
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_hanoi:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        li $v0, 0
        la $t0, g_MOVES
        
        sd $v0, 0($t0)
        li $v0, 10
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_move
        nop
        daddiu $sp, $sp, 32
        la $v0, s_7
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $t0, g_MOVES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_8
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_sort:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -56
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L45
        nop
        la $v0, s_9
        
        sd $v0, 16($fp)
L45:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_length
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 31
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        beqz $v0, L47
        nop
        li $v0, 31
        sd $v0, -8($fp)
L47:
        li $v0, 0
        sd $v0, -16($fp)
        ld $v0, -8($fp)
        sd $v0, -40($fp)
L49:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L51
        nop
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L50:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L49
        nop
L51:
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        li $v0, 0
        sd $v0, -16($fp)
        ld $v0, -8($fp)
        sd $v0, -48($fp)
L52:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -48($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L54
        nop
        li $v0, 0
        sd $v0, -24($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -56($fp)
L55:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L57
        nop
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        beqz $v0, L58
        nop
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        sd $v0, -32($fp)
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L58:
L56:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L55
        nop
L57:
L53:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L52
        nop
L54:
        la $v0, s_10
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, b_WORK
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_11
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_bits:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -32
        li $v0, 7
        sd $v0, -8($fp)
        li $v0, -6
        sd $v0, -16($fp)
        li $v0, 12
        sd $v0, -24($fp)
        li $v0, 30000
        sd $v0, -32($fp)
        la $v0, s_12
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 64
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_13
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_14
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 1
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsllv $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_15
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 9
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsrav $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_16
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_17
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mfhi $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_18
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_19
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        not $v0, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_3
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_echo:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_free_place:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        la $v0, b_SLOTS
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_USED
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 15
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, -16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        and $v0, $v1, $v0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_room:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        lui $v0, 0x4
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 256
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L60
        nop
        la $v0, s_20
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L60:
        la $v0, s_21
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        jal f_free_place
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_22
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, b_SLOTS
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        lui $v0, 0x4
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_free_place
        nop
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_23
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_hexin:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -32
        li $v0, 0
        sd $v0, -8($fp)
        li $v0, 0
        sd $v0, -16($fp)
L62:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L63
        nop
        jal f___getc
        nop
        sd $v0, -24($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L64
        nop
        j L62
        nop
L64:
        li $v0, -1
        sd $v0, -32($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 48
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L68
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 57
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L68:
        beqz $v0, L66
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 48
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L67
        nop
L66:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 97
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L71
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 102
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L71:
        beqz $v0, L69
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 87
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L70
        nop
L69:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 65
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L74
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 70
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L74:
        beqz $v0, L72
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 55
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L73
        nop
L72:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 46
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L75
        nop
        li $v0, -1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L75:
L73:
L70:
L67:
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L77
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
L77:
        j L62
        nop
L63:
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_load:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -56
        lui $v0, 0x4
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 256
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L79
        nop
        jal f_room
        nop
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L79:
        jal f_free_place
        nop
        sd $v0, -8($fp)
        li $v0, 72
        sd $v0, -16($fp)
        la $v0, s_24
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        sd $v0, -24($fp)
L81:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L82
        nop
        jal f_hexin
        nop
        sd $v0, -56($fp)
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L83
        nop
        la $v0, s_25
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L83:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L81
        nop
L82:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -32($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -40($fp)
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 79
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 77
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 83
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 65
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 4
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L85:
        sd $v0, -48($fp)
        ld $v0, -48($fp)
        beqz $v0, L86
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L86
        nop
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_SLOTS
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        lui $v0, 0x4
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
        beqz $v0, L86
        nop
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L86:
        sd $v0, -48($fp)
L87:
        jal f_hexin
        nop
        sd $v0, -56($fp)
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L89
        nop
        j L88
        nop
L89:
        ld $v0, -48($fp)
        beqz $v0, L93
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L93:
        beqz $v0, L91
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L91:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L87
        nop
L88:
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L96
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L96:
        beqz $v0, L94
        nop
        la $v0, s_26
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L94:
L97:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L98
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L97
        nop
L98:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 48
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 56
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_SLOTS
        
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        la $t0, g_USED
        
        sd $v0, 0($t0)
        la $v0, s_27
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_28
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_29
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_listing:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -24
        li $v0, 0
        sd $v0, -8($fp)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        sd $v0, -24($fp)
L99:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L101
        nop
        la $v0, b_CAB
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 5
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        la $v0, s_30
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_pad
        nop
        daddiu $sp, $sp, 16
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 6
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_pad
        nop
        daddiu $sp, $sp, 16
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
L100:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L99
        nop
L101:
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_selftest:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -24
        la $v0, s_31
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        sd $v0, -8($fp)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        sd $v0, -24($fp)
L102:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L104
        nop
        la $v0, b_CAB
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 5
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L107
        nop
        ld $v0, -16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_32
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L107:
        beqz $v0, L105
        nop
        la $v0, s_30
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_pad
        nop
        daddiu $sp, $sp, 16
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_33
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_run
        nop
        daddiu $sp, $sp, 16
L105:
L103:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L102
        nop
L104:
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_readline:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        li $v0, 0
        sd $v0, -8($fp)
L108:
        jal f___getc
        nop
        sd $v0, -16($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L110
        nop
        j L108
        nop
L110:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 13
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L112
        nop
        j L109
        nop
L112:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L116
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 127
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L116:
        beqz $v0, L114
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        beqz $v0, L117
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -8($fp)
        li $v0, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        li $v0, 32
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
        li $v0, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
L117:
        j L108
        nop
L114:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L121
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 78
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L121:
        beqz $v0, L119
        nop
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
L119:
        j L108
        nop
L109:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        jal f_nl
        nop
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_command:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -24
        la $v0, b_LINE
        
        sd $v0, -8($fp)
L122:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L124
        nop
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L124:
        beqz $v0, L123
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L122
        nop
L123:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L125
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
L127:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L128
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L127
        nop
L128:
L125:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L129
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L129:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_34
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L131
        nop
        la $v0, s_35
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_36
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_37
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_38
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_39
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_40
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_41
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_42
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L131:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_43
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L133
        nop
        jal f_listing
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L133:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_44
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L135
        nop
        jal f_selftest
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L135:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_45
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L137
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L137:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_46
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L139
        nop
        jal f_room
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L139:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_47
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L141
        nop
        jal f_load
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L141:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_48
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        bnez $v0, L145
        nop
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_49
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
L145:
        beqz $v0, L143
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -24($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L146
        nop
        la $v0, s_50
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L147
        nop
L146:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_49
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L148
        nop
        la $v0, s_51
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_52
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_53
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L149
        nop
L148:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L150
        nop
        la $v0, s_54
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L151
        nop
L150:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
L151:
L149:
L147:
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L143:
        la $v0, b_LINE
        
        sd $v0, -16($fp)
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_55
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L152
        nop
        ld $v0, -8($fp)
        sd $v0, -16($fp)
L154:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L156
        nop
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L156:
        beqz $v0, L155
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L154
        nop
L155:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L157
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
L157:
L152:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -24($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L159
        nop
        la $v0, s_56
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L159:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_run
        nop
        daddiu $sp, $sp, 16
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_main:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        la $v0, s_57
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_58
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_59
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_60
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_61
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_58
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_62
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_63
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_64
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_66
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_hello
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_67
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_68
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_primes
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_69
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_70
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_fib
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_71
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_72
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_total
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_73
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_74
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_hanoi
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_75
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_76
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_sort
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_77
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_78
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_bits
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_32
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_79
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, f_echo
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        jal f_nl
        nop
        la $v0, s_80
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_0
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_81
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_82
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        jal f_selftest
        nop
L161:
        la $v0, s_83
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        jal f_readline
        nop
        jal f_command
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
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
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j halted
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
        .balign 8
s_0:
        .ascii "MIPS64 (little-endian)"; .byte 0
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
