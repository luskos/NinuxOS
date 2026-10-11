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
        li $v0, 2
        la $t0, g_OWNER
        
        sd $v0, 0($t0)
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
f_tm_puts:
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
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_tm_putn:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L7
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
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
L7:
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
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_tm_nl:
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
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
f_tm_head:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        li $v0, 48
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
f_tm_seal:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23374
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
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
f_tm_write:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23374
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, 48($fp)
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
        ld $v0, 48($fp)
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
        ld $v0, 48($fp)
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
        ld $v0, 48($fp)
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
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23886
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, 48($fp)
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
f_tm_fill:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        li $v0, 0
        sd $v0, -8($fp)
        ld $v0, 24($fp)
        sd $v0, -16($fp)
L9:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L11
        nop
        ld $v0, 32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L10:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L9
        nop
L11:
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
f_tm_start:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 24($fp)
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
        la $t0, g_TM_FROM
        
        sd $v0, 0($t0)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, -16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        and $v0, $v1, $v0
        la $t0, g_TM_BYTES
        
        sd $v0, 0($t0)
        li $v0, 0
        la $t0, g_TM_FAULTS
        
        sd $v0, 0($t0)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 256
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L12
        nop
        li $v0, 0
        la $t0, g_TM_BYTES
        
        sd $v0, 0($t0)
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L12:
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 229
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_fill
        nop
        daddiu $sp, $sp, 24
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_write
        nop
        daddiu $sp, $sp, 40
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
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
f_tm_inside:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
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
f_tm_holds:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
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
f_tm_sound:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -8($fp)
        ld $v0, 16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23374
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L16
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L16:
        beqz $v0, L14
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L14:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        bnez $v0, L19
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
L19:
        beqz $v0, L17
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L17:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L20
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23886
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L20:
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
f_tm_next:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_sound
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L23
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L23:
        beqz $v0, L21
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L21:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, 16($fp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L24
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L24:
        ld $v0, 16($fp)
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
f_tm_find:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L26
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L26:
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -8($fp)
L28:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L29
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L32
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L32:
        beqz $v0, L30
        nop
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L30:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        j L28
        nop
L29:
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
f_tm_free:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        li $v0, 0
        sd $v0, -8($fp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -16($fp)
L33:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L35
        nop
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L35:
        beqz $v0, L34
        nop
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
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L36
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_holds
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
L36:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
        j L33
        nop
L34:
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
f_tm_largest:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        li $v0, 0
        sd $v0, -8($fp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -16($fp)
L38:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L40
        nop
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L40:
        beqz $v0, L39
        nop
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
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L43
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L44
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_holds
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_holds
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
L44:
L43:
        beqz $v0, L41
        nop
        ld $v0, -16($fp)
        sd $v0, -8($fp)
L41:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
        j L38
        nop
L39:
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
f_tm_may:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        jal f_tm_free
        nop
        sd $v0, -8($fp)
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L45
        nop
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L45:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 4096
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L47
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L47:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 4
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        ddiv $zero, $v1, $v0
        mflo $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dmult $v1, $v0
        mflo $v0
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
f_tm_give:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -64
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L51
        nop
        ld $v0, 40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        bnez $v0, L51
        nop
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        bnez $v0, L51
        nop
        ld $v0, 40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_may
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
L51:
        beqz $v0, L49
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L49:
        jal f_tm_head
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
        sd $v0, -8($fp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -16($fp)
L52:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L53
        nop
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
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L56
        nop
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
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L56
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L57
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L57:
L56:
        beqz $v0, L54
        nop
        j L53
        nop
L54:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
        j L52
        nop
L53:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L58
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L58:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -24($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L60
        nop
        ld $v0, -24($fp)
        sd $v0, -8($fp)
L60:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        sd $v0, -32($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -40($fp)
        li $v0, 0
        sd $v0, -48($fp)
        li $v0, 0
        sd $v0, -56($fp)
        ld $v0, -40($fp)
        sd $v0, -64($fp)
L62:
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -64($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L64
        nop
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 229
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L65
        nop
        li $v0, 1
        sd $v0, -48($fp)
L65:
L63:
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -56($fp)
        j L62
        nop
L64:
        ld $v0, -48($fp)
        beqz $v0, L67
        nop
        la $t0, g_TM_FAULTS
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        la $t0, g_TM_FAULTS
        
        sd $v0, 0($t0)
        la $v0, s_1
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
L67:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L69
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_write
        nop
        daddiu $sp, $sp, 40
L69:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_write
        nop
        daddiu $sp, $sp, 40
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_head
        nop
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_fill
        nop
        daddiu $sp, $sp, 24
        ld $v0, -32($fp)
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
f_tm_take:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -40
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L73
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L73
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
L73:
        beqz $v0, L71
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L71:
        ld $v0, -8($fp)
        sd $v0, -16($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -24($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -32($fp)
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L76
        nop
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
        beqz $v0, L76
        nop
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_sound
        nop
        daddiu $sp, $sp, 8
L76:
        beqz $v0, L74
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
L74:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L79
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23886
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L79:
        beqz $v0, L77
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -40($fp)
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L82
        nop
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_sound
        nop
        daddiu $sp, $sp, 8
        beqz $v0, L82
        nop
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
L82:
        beqz $v0, L80
        nop
        ld $v0, -40($fp)
        sd $v0, -16($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
L80:
L77:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 229
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_fill
        nop
        daddiu $sp, $sp, 24
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_write
        nop
        daddiu $sp, $sp, 40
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
f_tm_hand:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        ld $v0, 24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L85
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
        bnez $v0, L85
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L85:
        beqz $v0, L83
        nop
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
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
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
f_tm_lock:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L88
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L88
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L88:
        beqz $v0, L86
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L86:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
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
f_tm_whose:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -8
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L89
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L89:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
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
f_tm_off:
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
L91:
        ld $v0, -16($fp)
        beqz $v0, L93
        nop
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L93:
        beqz $v0, L92
        nop
        li $v0, 0
        sd $v0, -16($fp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -24($fp)
L94:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L95
        nop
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
        ld $v0, 24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L98
        nop
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L99
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, 16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L99:
L98:
        beqz $v0, L96
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_take
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        li $v0, 1
        sd $v0, -16($fp)
        j L95
        nop
L96:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -24($fp)
        j L94
        nop
L95:
        j L91
        nop
L92:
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
f_tm_leave:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L100
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L100:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_off
        nop
        daddiu $sp, $sp, 16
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
f_tm_end_call:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L102
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L102:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_off
        nop
        daddiu $sp, $sp, 16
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
f_tm_list:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L104
        nop
        la $v0, s_2
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L104:
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -8($fp)
L106:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L107
        nop
        la $v0, s_3
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_4
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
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
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_5
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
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
        beqz $v0, L108
        nop
        la $v0, s_6
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        j L109
        nop
L108:
        la $v0, s_7
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 24
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -16($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L110
        nop
        la $v0, s_8
        
        j L111
        nop
L110:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L112
        nop
        la $v0, s_9
        
        j L113
        nop
L112:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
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
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -16($fp)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L116
        nop
        la $v0, s_12
        
        j L117
        nop
L116:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L118
        nop
        la $v0, s_13
        
        j L119
        nop
L118:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L120
        nop
        la $v0, s_14
        
        j L121
        nop
L120:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 4
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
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
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
L109:
        jal f_tm_nl
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        j L106
        nop
L107:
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
f_tm_check:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -64
        li $v0, 0
        sd $v0, -8($fp)
        li $v0, 0
        sd $v0, -16($fp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        sd $v0, -24($fp)
L124:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L126
        nop
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L126:
        beqz $v0, L125
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        sd $v0, -32($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_sound
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L127
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        la $v0, s_17
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23374
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        bnez $v0, L131
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_seal
        nop
        daddiu $sp, $sp, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L131:
        beqz $v0, L129
        nop
        la $v0, s_18
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
        ld $v0, -8($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L129:
        la $v0, s_19
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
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
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_20
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
        j L128
        nop
L127:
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
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L132
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        sd $v0, -40($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_holds
        nop
        daddiu $sp, $sp, 8
        sd $v0, -48($fp)
        li $v0, 0
        sd $v0, -56($fp)
        ld $v0, -48($fp)
        sd $v0, -64($fp)
L134:
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -64($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L136
        nop
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 229
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L137
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        la $v0, s_21
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_FROM
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_22
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
        j L136
        nop
L137:
L135:
        ld $v0, -56($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -56($fp)
        j L134
        nop
L136:
L132:
L128:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_next
        nop
        daddiu $sp, $sp, 8
        sd $v0, -24($fp)
        j L124
        nop
L125:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L139
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        la $v0, s_23
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_nl
        nop
L139:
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
f_puts:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
L141:
        ld $v0, 16($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L142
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
        j L141
        nop
L142:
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
        beqz $v0, L143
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
L143:
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L145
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
L145:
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
L147:
        ld $v0, 24($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L149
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
L149:
        beqz $v0, L148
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
        j L147
        nop
L148:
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
L150:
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
        beqz $v0, L151
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L150
        nop
L151:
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
L152:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L154
        nop
        li $v0, 32
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f___putc
        nop
        daddiu $sp, $sp, 8
L153:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L152
        nop
L154:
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
        beqz $v0, L155
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L155:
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
L157:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L159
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
        beqz $v0, L160
        nop
        ld $v0, -16($fp)
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L160:
L158:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L157
        nop
L159:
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
        beqz $v0, L162
        nop
        ld $v0, 24($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $v0, s_24
        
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
L162:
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
        la $v0, s_25
        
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
        la $v0, s_22
        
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
        la $v0, s_26
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 2
        sd $v0, -8($fp)
        li $v0, 100
        sd $v0, -32($fp)
L164:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L166
        nop
        li $v0, 2
        sd $v0, -16($fp)
        li $v0, 1
        sd $v0, -24($fp)
L167:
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
        beqz $v0, L168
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
        beqz $v0, L169
        nop
        li $v0, 0
        sd $v0, -24($fp)
        j L168
        nop
L169:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L167
        nop
L168:
        ld $v0, -24($fp)
        beqz $v0, L171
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
L171:
L165:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L164
        nop
L166:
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
        la $v0, s_27
        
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
L173:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L175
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
L174:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L173
        nop
L175:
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
L176:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L178
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
L177:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L176
        nop
L178:
        la $v0, s_28
        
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
        beqz $v0, L179
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L179:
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
        la $v0, s_29
        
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
        la $v0, s_30
        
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
        beqz $v0, L181
        nop
        la $v0, s_31
        
        sd $v0, 16($fp)
L181:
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
        beqz $v0, L183
        nop
        li $v0, 31
        sd $v0, -8($fp)
L183:
        li $v0, 0
        sd $v0, -16($fp)
        ld $v0, -8($fp)
        sd $v0, -40($fp)
L185:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L187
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
L186:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L185
        nop
L187:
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
L188:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -48($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L190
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
L191:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L193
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
        beqz $v0, L194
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
L194:
L192:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -24($fp)
        j L191
        nop
L193:
L189:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L188
        nop
L190:
        la $v0, s_32
        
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
        la $v0, s_33
        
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
        la $v0, s_34
        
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
        la $v0, s_35
        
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
        la $v0, s_36
        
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
        la $v0, s_37
        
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
        la $v0, s_38
        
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
        la $v0, s_39
        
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
        la $v0, s_40
        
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
        la $v0, s_41
        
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
        la $v0, s_22
        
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
f_room:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -16
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L196
        nop
        la $v0, s_42
        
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
L196:
        jal f_tm_largest
        nop
        sd $v0, -8($fp)
        li $v0, 0
        sd $v0, -16($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L198
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_holds
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
        la $t0, g_OWNER
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_may
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L200
        nop
        la $t0, g_OWNER
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_may
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
L200:
L198:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 64
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L202
        nop
        la $v0, s_43
        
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
L202:
        la $v0, s_44
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_45
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_46
        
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
L204:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L205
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
        beqz $v0, L206
        nop
        j L204
        nop
L206:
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
        beqz $v0, L210
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 57
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L210:
        beqz $v0, L208
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 48
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L209
        nop
L208:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 97
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L213
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 102
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L213:
        beqz $v0, L211
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 87
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L212
        nop
L211:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 65
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L216
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 70
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        xori $v0, $v0, 1
L216:
        beqz $v0, L214
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 55
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L215
        nop
L214:
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 46
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L217
        nop
        li $v0, -1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L217:
L215:
L212:
L209:
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L219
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
L219:
        j L204
        nop
L205:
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
        daddiu $sp, $sp, -72
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L221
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
L221:
        li $v0, 72
        sd $v0, -8($fp)
        la $v0, s_47
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        li $v0, 0
        sd $v0, -16($fp)
L223:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L224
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
        beqz $v0, L225
        nop
        la $v0, s_48
        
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
L225:
        la $v0, b_HEADBUF
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L223
        nop
L224:
        la $v0, b_HEADBUF
        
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
        sd $v0, -24($fp)
        la $v0, b_HEADBUF
        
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
        sd $v0, -32($fp)
        la $v0, b_HEADBUF
        
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 79
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L227
        nop
        la $v0, b_HEADBUF
        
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
        beqz $v0, L227
        nop
        la $v0, b_HEADBUF
        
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
        beqz $v0, L227
        nop
        la $v0, b_HEADBUF
        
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
L227:
        sd $v0, -40($fp)
        ld $v0, -40($fp)
        beqz $v0, L228
        nop
        la $v0, b_HEADBUF
        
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
        beqz $v0, L228
        nop
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L228
        nop
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L228
        nop
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 16
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L228:
        sd $v0, -40($fp)
        li $v0, 0
        sd $v0, -48($fp)
        ld $v0, -40($fp)
        beqz $v0, L229
        nop
        la $t0, g_OWNER
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 4
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_HEADBUF
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_give
        nop
        daddiu $sp, $sp, 40
        sd $v0, -48($fp)
L229:
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L231
        nop
        li $v0, 0
        sd $v0, -64($fp)
        ld $v0, -8($fp)
        sd $v0, -72($fp)
L233:
        ld $v0, -64($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -72($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L235
        nop
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -64($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, b_HEADBUF
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -64($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        lbu $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L234:
        ld $v0, -64($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -64($fp)
        j L233
        nop
L235:
L231:
L236:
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
        beqz $v0, L238
        nop
        j L237
        nop
L238:
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L242
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L242:
        beqz $v0, L240
        nop
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -16($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -56($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
L240:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -16($fp)
        j L236
        nop
L237:
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L245
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
L245:
        beqz $v0, L243
        nop
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L246
        nop
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_take
        nop
        daddiu $sp, $sp, 8
L246:
        la $v0, s_49
        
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
L243:
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_lock
        nop
        daddiu $sp, $sp, 8
        ld $v0, -48($fp)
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
        ld $v0, -48($fp)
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
        ld $v0, -48($fp)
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
        ld $v0, -48($fp)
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
        ld $v0, -48($fp)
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
        la $t0, g_OWNER
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        la $t0, g_OWNER
        
        sd $v0, 0($t0)
        la $v0, s_50
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -48($fp)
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
        la $v0, s_51
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_52
        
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
f_drop:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -40
        ld $v0, 16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -8($fp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L248
        nop
        la $v0, s_53
        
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
L248:
        li $v0, 0
        sd $v0, -16($fp)
        ld $v0, -8($fp)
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
        beqz $v0, L250
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_whose
        nop
        daddiu $sp, $sp, 8
        sd $v0, -16($fp)
L250:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L252
        nop
        la $v0, s_54
        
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
L252:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_leave
        nop
        daddiu $sp, $sp, 8
        la $v0, b_CAB
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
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
        sd $v0, -24($fp)
L254:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L255
        nop
        li $v0, 0
        sd $v0, -32($fp)
        li $v0, 5
        sd $v0, -40($fp)
L256:
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -40($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L258
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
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
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 5
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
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
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
L257:
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -32($fp)
        j L256
        nop
L258:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L254
        nop
L255:
        la $t0, g_COUNT
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        la $t0, g_COUNT
        
        sd $v0, 0($t0)
        la $v0, s_55
        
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
f_trial:
        daddiu $sp, $sp, -16
        move $t0, $ra
        sd $t0, 8($sp)
        sd $fp, 0($sp)
        move $fp, $sp
        daddiu $sp, $sp, -48
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L259
        nop
        la $v0, s_56
        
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
L259:
        li $v0, 7
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 100
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_give
        nop
        daddiu $sp, $sp, 40
        sd $v0, -8($fp)
        li $v0, 7
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1000
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_give
        nop
        daddiu $sp, $sp, 40
        sd $v0, -16($fp)
        li $v0, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 64
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_give
        nop
        daddiu $sp, $sp, 40
        sd $v0, -24($fp)
        la $v0, s_57
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        jal f_tm_list
        nop
        la $v0, s_58
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 10
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_whose
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_59
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 9
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_hand
        nop
        daddiu $sp, $sp, 16
        ld $v0, -24($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_whose
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_60
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_61
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 7
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_free
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 2
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 3
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_give
        nop
        daddiu $sp, $sp, 40
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L261
        nop
        la $v0, s_62
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L262
        nop
L261:
        la $v0, s_63
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
L262:
        la $v0, s_64
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        li $v0, 7
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_end_call
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_65
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_66
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_find
        nop
        daddiu $sp, $sp, 8
        sd $v0, -32($fp)
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -32($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        ld $v0, 0($v0)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        dsubu $v0, $v1, $v0
        sd $v0, -40($fp)
        jal f_tm_largest
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_inside
        nop
        daddiu $sp, $sp, 8
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 40
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -48($fp)
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        jal f_tm_check
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_67
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        ld $v0, -40($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 23886
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sd $v0, 0($v1)
        ld $v0, -48($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 229
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        sb $v0, 0($v1)
        li $v0, 7
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_leave
        nop
        daddiu $sp, $sp, 8
        li $v0, 9
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_leave
        nop
        daddiu $sp, $sp, 8
        la $v0, s_68
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        jal f_tm_check
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_69
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        jal f_tm_list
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
L263:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L265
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
        la $v0, s_70
        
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
L264:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L263
        nop
L265:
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
        la $v0, s_71
        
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
L266:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        ld $v0, -24($fp)
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        beqz $v0, L268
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
        beqz $v0, L271
        nop
        ld $v0, -16($fp)
        ld $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_72
        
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
L271:
        beqz $v0, L269
        nop
        la $v0, s_70
        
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
        la $v0, s_73
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_run
        nop
        daddiu $sp, $sp, 16
L269:
L267:
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L266
        nop
L268:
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
L272:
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
        beqz $v0, L274
        nop
        j L272
        nop
L274:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 13
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L276
        nop
        j L273
        nop
L276:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 8
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        bnez $v0, L280
        nop
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 127
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
L280:
        beqz $v0, L278
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v0, $v1
        beqz $v0, L281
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
L281:
        j L272
        nop
L278:
        ld $v0, -16($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
        xori $v0, $v0, 1
        beqz $v0, L285
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 78
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        slt $v0, $v1, $v0
L285:
        beqz $v0, L283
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
L283:
        j L272
        nop
L273:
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
L286:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L288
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
L288:
        beqz $v0, L287
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L286
        nop
L287:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L289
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
L291:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L292
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L291
        nop
L292:
L289:
        la $v0, b_LINE
        
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L293
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L293:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_74
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L295
        nop
        la $v0, s_75
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_76
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_77
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_78
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_79
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_80
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_81
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_82
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_83
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_84
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_85
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_86
        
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
L295:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_87
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L297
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
L297:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_88
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L299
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
L299:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_89
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L301
        nop
        li $v0, 0
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L301:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_90
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L303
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
L303:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_91
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L305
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
L305:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_92
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L307
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_drop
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
L307:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_93
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L309
        nop
        jal f_tm_list
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L309:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_94
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L311
        nop
        jal f_tm_check
        nop
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_95
        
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
L311:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_96
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L313
        nop
        jal f_trial
        nop
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L313:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_97
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        bnez $v0, L317
        nop
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_98
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
L317:
        beqz $v0, L315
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
        beqz $v0, L318
        nop
        la $v0, s_53
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L319
        nop
L318:
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_98
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L320
        nop
        la $v0, s_99
        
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
        la $v0, s_100
        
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
        la $v0, s_101
        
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
        j L321
        nop
L320:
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
        beqz $v0, L322
        nop
        la $v0, s_102
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        j L323
        nop
L322:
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
L323:
L321:
L319:
        li $v0, 1
        move $sp, $fp
        ld $fp, 0($sp)
        ld $t0, 8($sp)
        move $ra, $t0
        daddiu $sp, $sp, 16
        jr $ra
        nop
L315:
        la $v0, b_LINE
        
        sd $v0, -16($fp)
        la $v0, b_LINE
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_103
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_same
        nop
        daddiu $sp, $sp, 16
        beqz $v0, L324
        nop
        ld $v0, -8($fp)
        sd $v0, -16($fp)
L326:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltu $v0, $zero, $v0
        beqz $v0, L328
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
L328:
        beqz $v0, L327
        nop
        ld $v0, -8($fp)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 1
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        daddu $v0, $v1, $v0
        sd $v0, -8($fp)
        j L326
        nop
L327:
        ld $v0, -8($fp)
        lbu $v0, 0($v0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 32
        ld $v1, 0($sp)
        daddiu $sp, $sp, 8
        xor $v0, $v1, $v0
        sltiu $v0, $v0, 1
        beqz $v0, L329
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
L329:
L324:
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
        beqz $v0, L331
        nop
        la $v0, s_104
        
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
L331:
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
        la $v0, s_105
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_106
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_107
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_108
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_109
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_106
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_110
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_111
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        li $v0, 0
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_put
        nop
        daddiu $sp, $sp, 40
        la $v0, s_112
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_114
        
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
        la $v0, s_115
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_116
        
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
        la $v0, s_117
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_118
        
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
        la $v0, s_119
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_120
        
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
        la $v0, s_121
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_122
        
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
        la $v0, s_123
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_124
        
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
        la $v0, s_125
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_126
        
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
        la $v0, s_72
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_113
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        la $v0, s_127
        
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
        la $v0, b_SLOTS
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        lui $v0, 0x4
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_tm_start
        nop
        daddiu $sp, $sp, 16
        la $v0, s_128
        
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
        la $v0, s_129
        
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
        la $v0, s_130
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        la $v0, s_131
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_puts
        nop
        daddiu $sp, $sp, 8
        la $t0, g_TM_BYTES
        
        ld $v0, 0($t0)
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_putn
        nop
        daddiu $sp, $sp, 8
        la $v0, s_132
        
        daddiu $sp, $sp, -8
        sd $v0, 0($sp)
        jal f_say
        nop
        daddiu $sp, $sp, 8
        jal f_selftest
        nop
L333:
        la $v0, s_133
        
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
        beqz $v0, L335
        nop
        j L334
        nop
L335:
        j L333
        nop
L334:
        la $v0, s_134
        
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
