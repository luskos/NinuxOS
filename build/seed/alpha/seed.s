# Seed.asmo for DEC Alpha (EV67)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        lda $30, piece 3 of boot_stack_top
        sll $30, 16, $30
        lda $30, piece 2 of boot_stack_top
        sll $30, 16, $30
        lda $30, piece 1 of boot_stack_top
        sll $30, 16, $30
        lda $30, piece 0 of boot_stack_top
        bsr $26, f___start
halted:
        br halted
f___start:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, 2($31)
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        stq $0, 0($2)
        bsr $26, f_main
        br halted
f___putc:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
L1:
        lda $0, -766($31)
        sll $0, 16, $0
        lda $0, -1024($0)
        sll $0, 16, $0
        lda $0, 1021($0)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L2
        br L1
L2:
        lda $0, -766($31)
        sll $0, 16, $0
        lda $0, -1024($0)
        sll $0, 16, $0
        lda $0, 1016($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f___getc:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, -766($31)
        sll $0, 16, $0
        lda $0, -1024($0)
        sll $0, 16, $0
        lda $0, 1021($0)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L3
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L3:
        lda $0, -766($31)
        sll $0, 16, $0
        lda $0, -1024($0)
        sll $0, 16, $0
        lda $0, 1016($0)
        ldbu $0, 0($0)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f___div:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 1($31)
        stq $0, -16($15)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L5
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L5:
L7:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
        beq $0, L8
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        sll $1, $0, $0
        stq $0, 16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        sll $1, $0, $0
        stq $0, -16($15)
        br L7
L8:
L9:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L10
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L11
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, 24($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        bis $1, $0, $0
        stq $0, -8($15)
L11:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        sra $1, $0, $0
        stq $0, 16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        sra $1, $0, $0
        stq $0, -16($15)
        br L9
L10:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f___mod:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_puts:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
L13:
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L14
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, 16($15)
        br L13
L14:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_putn:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
L15:
        lda $0, 48($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___mod
        lda $30, 16($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_nl:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, 13($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_head:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, 48($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_seal:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23374($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_write:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23374($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23886($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 48($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_fill:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $0, 0($31)
        stq $0, -8($15)
        ldq $0, 24($15)
        stq $0, -16($15)
L17:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L19
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L18:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L17
L19:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_start:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 15($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, -16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        stq $0, 0($2)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, -16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        stq $0, 0($2)
        lda $0, 0($31)
        lda $2, piece 3 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FAULTS
        stq $0, 0($2)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 256($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L20
        lda $0, 0($31)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        stq $0, 0($2)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L20:
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 229($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_fill
        lda $30, 24($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_write
        lda $30, 40($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_inside:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_holds:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_sound:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -8($15)
        ldq $0, 16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23374($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L24
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L24:
        beq $0, L22
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L22:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L27
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
L27:
        beq $0, L25
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L25:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L28
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23886($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L28:
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_next:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_sound
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L31
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L31:
        beq $0, L29
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L29:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, 16($15)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L32
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L32:
        ldq $0, 16($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_find:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L34
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L34:
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -8($15)
L36:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L37
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L40
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L40:
        beq $0, L38
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L38:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -8($15)
        br L36
L37:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_free:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -16($15)
L41:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L43
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L43:
        beq $0, L42
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L44
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L44:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -16($15)
        br L41
L42:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_largest:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -16($15)
L46:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L48
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L48:
        beq $0, L47
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L51
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L52
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
L52:
L51:
        beq $0, L49
        ldq $0, -16($15)
        stq $0, -8($15)
L49:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -16($15)
        br L46
L47:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_may:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        bsr $26, f_tm_free
        stq $0, -8($15)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L53
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L53:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4096($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L55
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L55:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_give:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -64($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L59
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L59
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L59
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_may
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
L59:
        beq $0, L57
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L57:
        bsr $26, f_tm_head
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 15($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, -16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        stq $0, -8($15)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -16($15)
L60:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L61
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L64
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L64
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L65
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L65:
L64:
        beq $0, L62
        br L61
L62:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -16($15)
        br L60
L61:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L66
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L66:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L68
        ldq $0, -24($15)
        stq $0, -8($15)
L68:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        stq $0, -32($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -40($15)
        lda $0, 0($31)
        stq $0, -48($15)
        lda $0, 0($31)
        stq $0, -56($15)
        ldq $0, -40($15)
        stq $0, -64($15)
L70:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L72
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 229($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L73
        lda $0, 1($31)
        stq $0, -48($15)
L73:
L71:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -56($15)
        br L70
L72:
        ldq $0, -48($15)
        beq $0, L75
        lda $2, piece 3 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FAULTS
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $2, piece 3 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FAULTS
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FAULTS
        stq $0, 0($2)
        lda $0, piece 3 of s_1
        sll $0, 16, $0
        lda $0, piece 2 of s_1
        sll $0, 16, $0
        lda $0, piece 1 of s_1
        sll $0, 16, $0
        lda $0, piece 0 of s_1
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
L75:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L77
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_write
        lda $30, 40($30)
L77:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_write
        lda $30, 40($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_head
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_fill
        lda $30, 24($30)
        ldq $0, -32($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_take:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -40($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L81
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L81
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L81:
        beq $0, L79
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L79:
        ldq $0, -8($15)
        stq $0, -16($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -24($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L84
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L84
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_sound
        lda $30, 8($30)
L84:
        beq $0, L82
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
L82:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L87
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23886($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L87:
        beq $0, L85
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -40($15)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L90
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_sound
        lda $30, 8($30)
        beq $0, L90
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L90:
        beq $0, L88
        ldq $0, -40($15)
        stq $0, -16($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
L88:
L85:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 229($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_fill
        lda $30, 24($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_write
        lda $30, 40($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_hand:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L93
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L93
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L93
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L93:
        beq $0, L91
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L91:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_lock:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L96
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L96
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L96:
        beq $0, L94
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L94:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_whose:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L97
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L97:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_off:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 1($31)
        stq $0, -16($15)
L99:
        ldq $0, -16($15)
        beq $0, L101
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L101:
        beq $0, L100
        lda $0, 0($31)
        stq $0, -16($15)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -24($15)
L102:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L103
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L106
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L107
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L107:
L106:
        beq $0, L104
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_take
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        lda $0, 1($31)
        stq $0, -16($15)
        br L103
L104:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -24($15)
        br L102
L103:
        br L99
L100:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_leave:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L108
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L108:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_off
        lda $30, 16($30)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_end_call:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L110
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L110:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_off
        lda $30, 16($30)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_list:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L112
        lda $0, piece 3 of s_2
        sll $0, 16, $0
        lda $0, piece 2 of s_2
        sll $0, 16, $0
        lda $0, piece 1 of s_2
        sll $0, 16, $0
        lda $0, piece 0 of s_2
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L112:
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -8($15)
L114:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L115
        lda $0, piece 3 of s_3
        sll $0, 16, $0
        lda $0, piece 2 of s_3
        sll $0, 16, $0
        lda $0, piece 1 of s_3
        sll $0, 16, $0
        lda $0, piece 0 of s_3
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_4
        sll $0, 16, $0
        lda $0, piece 2 of s_4
        sll $0, 16, $0
        lda $0, piece 1 of s_4
        sll $0, 16, $0
        lda $0, piece 0 of s_4
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_5
        sll $0, 16, $0
        lda $0, piece 2 of s_5
        sll $0, 16, $0
        lda $0, piece 1 of s_5
        sll $0, 16, $0
        lda $0, piece 0 of s_5
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L116
        lda $0, piece 3 of s_6
        sll $0, 16, $0
        lda $0, piece 2 of s_6
        sll $0, 16, $0
        lda $0, piece 1 of s_6
        sll $0, 16, $0
        lda $0, piece 0 of s_6
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        br L117
L116:
        lda $0, piece 3 of s_7
        sll $0, 16, $0
        lda $0, piece 2 of s_7
        sll $0, 16, $0
        lda $0, piece 1 of s_7
        sll $0, 16, $0
        lda $0, piece 0 of s_7
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L118
        lda $0, piece 3 of s_8
        sll $0, 16, $0
        lda $0, piece 2 of s_8
        sll $0, 16, $0
        lda $0, piece 1 of s_8
        sll $0, 16, $0
        lda $0, piece 0 of s_8
        br L119
L118:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L120
        lda $0, piece 3 of s_9
        sll $0, 16, $0
        lda $0, piece 2 of s_9
        sll $0, 16, $0
        lda $0, piece 1 of s_9
        sll $0, 16, $0
        lda $0, piece 0 of s_9
        br L121
L120:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L122
        lda $0, piece 3 of s_10
        sll $0, 16, $0
        lda $0, piece 2 of s_10
        sll $0, 16, $0
        lda $0, piece 1 of s_10
        sll $0, 16, $0
        lda $0, piece 0 of s_10
        br L123
L122:
        lda $0, piece 3 of s_11
        sll $0, 16, $0
        lda $0, piece 2 of s_11
        sll $0, 16, $0
        lda $0, piece 1 of s_11
        sll $0, 16, $0
        lda $0, piece 0 of s_11
L123:
L121:
L119:
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L124
        lda $0, piece 3 of s_12
        sll $0, 16, $0
        lda $0, piece 2 of s_12
        sll $0, 16, $0
        lda $0, piece 1 of s_12
        sll $0, 16, $0
        lda $0, piece 0 of s_12
        br L125
L124:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L126
        lda $0, piece 3 of s_13
        sll $0, 16, $0
        lda $0, piece 2 of s_13
        sll $0, 16, $0
        lda $0, piece 1 of s_13
        sll $0, 16, $0
        lda $0, piece 0 of s_13
        br L127
L126:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L128
        lda $0, piece 3 of s_14
        sll $0, 16, $0
        lda $0, piece 2 of s_14
        sll $0, 16, $0
        lda $0, piece 1 of s_14
        sll $0, 16, $0
        lda $0, piece 0 of s_14
        br L129
L128:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L130
        lda $0, piece 3 of s_15
        sll $0, 16, $0
        lda $0, piece 2 of s_15
        sll $0, 16, $0
        lda $0, piece 1 of s_15
        sll $0, 16, $0
        lda $0, piece 0 of s_15
        br L131
L130:
        lda $0, piece 3 of s_16
        sll $0, 16, $0
        lda $0, piece 2 of s_16
        sll $0, 16, $0
        lda $0, piece 1 of s_16
        sll $0, 16, $0
        lda $0, piece 0 of s_16
L131:
L129:
L127:
L125:
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
L117:
        bsr $26, f_tm_nl
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -8($15)
        br L114
L115:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_tm_check:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -64($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 0($31)
        stq $0, -16($15)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        stq $0, -24($15)
L132:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L134
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L134:
        beq $0, L133
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -32($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_sound
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L135
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        lda $0, piece 3 of s_17
        sll $0, 16, $0
        lda $0, piece 2 of s_17
        sll $0, 16, $0
        lda $0, piece 1 of s_17
        sll $0, 16, $0
        lda $0, piece 0 of s_17
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        ldq $0, -24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23374($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L139
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_seal
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L139:
        beq $0, L137
        lda $0, piece 3 of s_18
        sll $0, 16, $0
        lda $0, piece 2 of s_18
        sll $0, 16, $0
        lda $0, piece 1 of s_18
        sll $0, 16, $0
        lda $0, piece 0 of s_18
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L137:
        lda $0, piece 3 of s_19
        sll $0, 16, $0
        lda $0, piece 2 of s_19
        sll $0, 16, $0
        lda $0, piece 1 of s_19
        sll $0, 16, $0
        lda $0, piece 0 of s_19
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_20
        sll $0, 16, $0
        lda $0, piece 2 of s_20
        sll $0, 16, $0
        lda $0, piece 1 of s_20
        sll $0, 16, $0
        lda $0, piece 0 of s_20
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
        br L136
L135:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L140
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        stq $0, -40($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        stq $0, -48($15)
        lda $0, 0($31)
        stq $0, -56($15)
        ldq $0, -48($15)
        stq $0, -64($15)
L142:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L144
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 229($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L145
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        lda $0, piece 3 of s_21
        sll $0, 16, $0
        lda $0, piece 2 of s_21
        sll $0, 16, $0
        lda $0, piece 1 of s_21
        sll $0, 16, $0
        lda $0, piece 0 of s_21
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_FROM
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_FROM
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
        br L144
L145:
L143:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -56($15)
        br L142
L144:
L140:
L136:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_next
        lda $30, 8($30)
        stq $0, -24($15)
        br L132
L133:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L147
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        lda $0, piece 3 of s_23
        sll $0, 16, $0
        lda $0, piece 2 of s_23
        sll $0, 16, $0
        lda $0, piece 1 of s_23
        sll $0, 16, $0
        lda $0, piece 0 of s_23
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        bsr $26, f_tm_nl
L147:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_at:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_new:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L149
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L149:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 31574($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_set:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, 40($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_put:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_get:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_row:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L153
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L153:
        beq $0, L151
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L151:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L156
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L156:
        beq $0, L154
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L154:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_check:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -80($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -16($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L159
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L159
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        bne $0, L159
        ldq $0, 16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 31574($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L159:
        beq $0, L157
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L157:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L162
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
L162:
        beq $0, L160
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L160:
        lda $0, 0($31)
        stq $0, -32($15)
        ldq $0, -24($15)
        stq $0, -80($15)
L163:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -80($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L165
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -40($15)
        ldq $0, -40($15)
        ldq $0, 0($0)
        stq $0, -48($15)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -56($15)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -64($15)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L168
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 15($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
L168:
        beq $0, L166
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L166:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L169
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L173
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        bne $0, L173
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        bne $0, L173
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
L173:
        beq $0, L171
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L171:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L176
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        bne $0, L177
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
L177:
L176:
        beq $0, L174
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L174:
L169:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 11($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L178
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_row
        lda $30, 24($30)
        stq $0, -72($15)
        ldq $0, -72($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L182
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_row
        lda $30, 24($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L182:
        beq $0, L180
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L180:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 14($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L185
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_row
        lda $30, 24($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L185:
        beq $0, L183
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L183:
L178:
L164:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L163
L165:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_work:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -80($30)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        ldq $0, 0($0)
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L186
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L186:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L188
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L188:
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        stq $0, -24($15)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        stq $0, -32($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 11($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L190
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -48($15)
        lda $0, 0($31)
        stq $0, -56($15)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_row
        lda $30, 24($30)
        stq $0, -80($15)
L192:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -80($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L194
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -64($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 14($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L195
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, -1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        stq $0, -64($15)
        br L196
L195:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -72($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 11($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L197
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        stq $0, -64($15)
        br L198
L197:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 12($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L199
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        bis $1, $0, $0
        stq $0, -64($15)
        br L200
L199:
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        stq $0, -64($15)
L200:
L198:
L196:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L193:
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -56($15)
        br L192
L194:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L190:
        lda $0, 0($31)
        stq $0, -40($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L201
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        and $1, $0, $0
        stq $0, -40($15)
        br L202
L201:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L203
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        bis $1, $0, $0
        stq $0, -40($15)
        br L204
L203:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L205
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        stq $0, -40($15)
        br L206
L205:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L207
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, -1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        stq $0, -40($15)
        br L208
L207:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L209
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -40($15)
        br L210
L209:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 7($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L211
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -40($15)
        br L212
L211:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L213
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L215
        lda $0, 1($31)
        stq $0, -40($15)
L215:
        br L214
L213:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -40($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L217
        ldq $0, -32($15)
        stq $0, -40($15)
L217:
L214:
L212:
L210:
L208:
L206:
L204:
L202:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_run:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -72($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_check
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L219
        lda $2, piece 3 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 2 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 1 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 0 of g_VT_REFUSED
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $2, piece 3 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 2 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 1 of g_VT_REFUSED
        sll $2, 16, $2
        lda $2, piece 0 of g_VT_REFUSED
        stq $0, 0($2)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L219:
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -16($15)
        lda $0, 0($31)
        stq $0, -24($15)
        ldq $0, 16($15)
        stq $0, -48($15)
L221:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L223
        lda $0, 0($31)
        stq $0, -32($15)
        ldq $0, -16($15)
        stq $0, -56($15)
L224:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L226
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_work
        lda $30, 24($30)
L225:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L224
L226:
        lda $0, 0($31)
        stq $0, -32($15)
        ldq $0, -16($15)
        stq $0, -64($15)
L227:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L229
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -40($15)
        ldq $0, -40($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L230
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L230:
L228:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L227
L229:
        lda $0, 0($31)
        stq $0, -32($15)
        ldq $0, -16($15)
        stq $0, -72($15)
L232:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L234
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -40($15)
        ldq $0, -40($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L235
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L235:
L233:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L232
L234:
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L222:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L221
L223:
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_name:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L237
        lda $0, piece 3 of s_24
        sll $0, 16, $0
        lda $0, piece 2 of s_24
        sll $0, 16, $0
        lda $0, piece 1 of s_24
        sll $0, 16, $0
        lda $0, piece 0 of s_24
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L237:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L239
        lda $0, piece 3 of s_25
        sll $0, 16, $0
        lda $0, piece 2 of s_25
        sll $0, 16, $0
        lda $0, piece 1 of s_25
        sll $0, 16, $0
        lda $0, piece 0 of s_25
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L239:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L241
        lda $0, piece 3 of s_26
        sll $0, 16, $0
        lda $0, piece 2 of s_26
        sll $0, 16, $0
        lda $0, piece 1 of s_26
        sll $0, 16, $0
        lda $0, piece 0 of s_26
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L241:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L243
        lda $0, piece 3 of s_27
        sll $0, 16, $0
        lda $0, piece 2 of s_27
        sll $0, 16, $0
        lda $0, piece 1 of s_27
        sll $0, 16, $0
        lda $0, piece 0 of s_27
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L243:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L245
        lda $0, piece 3 of s_28
        sll $0, 16, $0
        lda $0, piece 2 of s_28
        sll $0, 16, $0
        lda $0, piece 1 of s_28
        sll $0, 16, $0
        lda $0, piece 0 of s_28
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L245:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L247
        lda $0, piece 3 of s_29
        sll $0, 16, $0
        lda $0, piece 2 of s_29
        sll $0, 16, $0
        lda $0, piece 1 of s_29
        sll $0, 16, $0
        lda $0, piece 0 of s_29
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L247:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L249
        lda $0, piece 3 of s_30
        sll $0, 16, $0
        lda $0, piece 2 of s_30
        sll $0, 16, $0
        lda $0, piece 1 of s_30
        sll $0, 16, $0
        lda $0, piece 0 of s_30
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L249:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 7($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L251
        lda $0, piece 3 of s_31
        sll $0, 16, $0
        lda $0, piece 2 of s_31
        sll $0, 16, $0
        lda $0, piece 1 of s_31
        sll $0, 16, $0
        lda $0, piece 0 of s_31
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L251:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L253
        lda $0, piece 3 of s_32
        sll $0, 16, $0
        lda $0, piece 2 of s_32
        sll $0, 16, $0
        lda $0, piece 1 of s_32
        sll $0, 16, $0
        lda $0, piece 0 of s_32
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L253:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 9($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L255
        lda $0, piece 3 of s_33
        sll $0, 16, $0
        lda $0, piece 2 of s_33
        sll $0, 16, $0
        lda $0, piece 1 of s_33
        sll $0, 16, $0
        lda $0, piece 0 of s_33
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L255:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L257
        lda $0, piece 3 of s_34
        sll $0, 16, $0
        lda $0, piece 2 of s_34
        sll $0, 16, $0
        lda $0, piece 1 of s_34
        sll $0, 16, $0
        lda $0, piece 0 of s_34
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L257:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 11($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L259
        lda $0, piece 3 of s_35
        sll $0, 16, $0
        lda $0, piece 2 of s_35
        sll $0, 16, $0
        lda $0, piece 1 of s_35
        sll $0, 16, $0
        lda $0, piece 0 of s_35
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L259:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 12($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L261
        lda $0, piece 3 of s_36
        sll $0, 16, $0
        lda $0, piece 2 of s_36
        sll $0, 16, $0
        lda $0, piece 1 of s_36
        sll $0, 16, $0
        lda $0, piece 0 of s_36
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L261:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 13($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L263
        lda $0, piece 3 of s_37
        sll $0, 16, $0
        lda $0, piece 2 of s_37
        sll $0, 16, $0
        lda $0, piece 1 of s_37
        sll $0, 16, $0
        lda $0, piece 0 of s_37
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L263:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 14($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L265
        lda $0, piece 3 of s_38
        sll $0, 16, $0
        lda $0, piece 2 of s_38
        sll $0, 16, $0
        lda $0, piece 1 of s_38
        sll $0, 16, $0
        lda $0, piece 0 of s_38
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L265:
        lda $0, piece 3 of s_39
        sll $0, 16, $0
        lda $0, piece 2 of s_39
        sll $0, 16, $0
        lda $0, piece 1 of s_39
        sll $0, 16, $0
        lda $0, piece 0 of s_39
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_vt_list:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -40($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -8($15)
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        stq $0, -40($15)
L267:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L269
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_at
        lda $30, 16($30)
        stq $0, -24($15)
        ldq $0, -24($15)
        ldq $0, 0($0)
        stq $0, -32($15)
        lda $0, piece 3 of s_40
        sll $0, 16, $0
        lda $0, piece 2 of s_40
        sll $0, 16, $0
        lda $0, piece 1 of s_40
        sll $0, 16, $0
        lda $0, piece 0 of s_40
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_4
        sll $0, 16, $0
        lda $0, piece 2 of s_4
        sll $0, 16, $0
        lda $0, piece 1 of s_4
        sll $0, 16, $0
        lda $0, piece 0 of s_4
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_name
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L270
        lda $0, piece 3 of s_41
        sll $0, 16, $0
        lda $0, piece 2 of s_41
        sll $0, 16, $0
        lda $0, piece 1 of s_41
        sll $0, 16, $0
        lda $0, piece 0 of s_41
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L274
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L274
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 14($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L274:
        beq $0, L272
        lda $0, piece 3 of s_42
        sll $0, 16, $0
        lda $0, piece 2 of s_42
        sll $0, 16, $0
        lda $0, piece 1 of s_42
        sll $0, 16, $0
        lda $0, piece 0 of s_42
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
L272:
L270:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 11($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L275
        lda $0, piece 3 of s_43
        sll $0, 16, $0
        lda $0, piece 2 of s_43
        sll $0, 16, $0
        lda $0, piece 1 of s_43
        sll $0, 16, $0
        lda $0, piece 0 of s_43
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_putn
        lda $30, 8($30)
L275:
        bsr $26, f_tm_nl
L268:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L267
L269:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_puts:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
L277:
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L278
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, 16($15)
        br L277
L278:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_nl:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, 13($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_say:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_nl
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_putn:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L279
        lda $0, 45($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, 16($15)
        negq $0, $0
        stq $0, 16($15)
L279:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L281
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
L281:
        lda $0, 48($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___mod
        lda $30, 16($30)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_same:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
L283:
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L285
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L285:
        beq $0, L284
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, 24($15)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, 16($15)
        br L283
L284:
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_length:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        lda $0, 0($31)
        stq $0, -8($15)
L286:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L287
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L286
L287:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_pad:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_length
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, 16($15)
        stq $0, -16($15)
L288:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L290
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
L289:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L288
L290:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_put:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L291
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L291:
        lda $0, piece 3 of b_CAB
        sll $0, 16, $0
        lda $0, piece 2 of b_CAB
        sll $0, 16, $0
        lda $0, piece 1 of b_CAB
        sll $0, 16, $0
        lda $0, piece 0 of b_CAB
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        stq $0, 0($2)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_find:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        stq $0, -24($15)
L293:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L295
        lda $0, piece 3 of b_CAB
        sll $0, 16, $0
        lda $0, piece 2 of b_CAB
        sll $0, 16, $0
        lda $0, piece 1 of b_CAB
        sll $0, 16, $0
        lda $0, piece 0 of b_CAB
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L296
        ldq $0, -16($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L296:
L294:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L293
L295:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_run:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -8($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L298
        ldq $0, 24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_44
        sll $0, 16, $0
        lda $0, piece 2 of s_44
        sll $0, 16, $0
        lda $0, piece 1 of s_44
        sll $0, 16, $0
        lda $0, piece 0 of s_44
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L298:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        jsr $26, ($0)
        lda $30, 8($30)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_hello:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, piece 3 of s_45
        sll $0, 16, $0
        lda $0, piece 2 of s_45
        sll $0, 16, $0
        lda $0, piece 1 of s_45
        sll $0, 16, $0
        lda $0, piece 0 of s_45
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_0
        sll $0, 16, $0
        lda $0, piece 2 of s_0
        sll $0, 16, $0
        lda $0, piece 1 of s_0
        sll $0, 16, $0
        lda $0, piece 0 of s_0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_primes:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -32($30)
        lda $0, piece 3 of s_46
        sll $0, 16, $0
        lda $0, piece 2 of s_46
        sll $0, 16, $0
        lda $0, piece 1 of s_46
        sll $0, 16, $0
        lda $0, piece 0 of s_46
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 2($31)
        stq $0, -8($15)
        lda $0, 100($31)
        stq $0, -32($15)
L300:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L302
        lda $0, 2($31)
        stq $0, -16($15)
        lda $0, 1($31)
        stq $0, -24($15)
L303:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
        beq $0, L304
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___mod
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L305
        lda $0, 0($31)
        stq $0, -24($15)
        br L304
L305:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L303
L304:
        ldq $0, -24($15)
        beq $0, L307
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
L307:
L301:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L300
L302:
        bsr $26, f_nl
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_fib:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -40($30)
        lda $0, piece 3 of s_47
        sll $0, 16, $0
        lda $0, piece 2 of s_47
        sll $0, 16, $0
        lda $0, piece 1 of s_47
        sll $0, 16, $0
        lda $0, piece 0 of s_47
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 1($31)
        stq $0, -16($15)
        lda $0, 0($31)
        stq $0, -24($15)
        lda $0, 23($31)
        stq $0, -40($15)
L309:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L311
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        ldq $0, -16($15)
        stq $0, -8($15)
        ldq $0, -32($15)
        stq $0, -16($15)
L310:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L309
L311:
        bsr $26, f_nl
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_total:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 1($31)
        stq $0, -16($15)
        lda $0, 101($31)
        stq $0, -24($15)
L312:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L314
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L313:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L312
L314:
        lda $0, piece 3 of s_48
        sll $0, 16, $0
        lda $0, piece 2 of s_48
        sll $0, 16, $0
        lda $0, piece 1 of s_48
        sll $0, 16, $0
        lda $0, piece 0 of s_48
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        bsr $26, f_nl
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_move:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L315
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L315:
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_move
        lda $30, 32($30)
        lda $2, piece 3 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 2 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 1 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 0 of g_MOVES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $2, piece 3 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 2 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 1 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 0 of g_MOVES
        stq $0, 0($2)
        ldq $0, 40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_move
        lda $30, 32($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_hanoi:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, 0($31)
        lda $2, piece 3 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 2 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 1 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 0 of g_MOVES
        stq $0, 0($2)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_move
        lda $30, 32($30)
        lda $0, piece 3 of s_49
        sll $0, 16, $0
        lda $0, piece 2 of s_49
        sll $0, 16, $0
        lda $0, piece 1 of s_49
        sll $0, 16, $0
        lda $0, piece 0 of s_49
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $2, piece 3 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 2 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 1 of g_MOVES
        sll $2, 16, $2
        lda $2, piece 0 of g_MOVES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_50
        sll $0, 16, $0
        lda $0, piece 2 of s_50
        sll $0, 16, $0
        lda $0, piece 1 of s_50
        sll $0, 16, $0
        lda $0, piece 0 of s_50
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_sort:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -56($30)
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L317
        lda $0, piece 3 of s_51
        sll $0, 16, $0
        lda $0, piece 2 of s_51
        sll $0, 16, $0
        lda $0, piece 1 of s_51
        sll $0, 16, $0
        lda $0, piece 0 of s_51
        stq $0, 16($15)
L317:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_length
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 31($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
        beq $0, L319
        lda $0, 31($31)
        stq $0, -8($15)
L319:
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        stq $0, -40($15)
L321:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L323
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L322:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L321
L323:
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        stq $0, -48($15)
L324:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L326
        lda $0, 0($31)
        stq $0, -24($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -56($15)
L327:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L329
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
        beq $0, L330
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        stq $0, -32($15)
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L330:
L328:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L327
L329:
L325:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L324
L326:
        lda $0, piece 3 of s_52
        sll $0, 16, $0
        lda $0, piece 2 of s_52
        sll $0, 16, $0
        lda $0, piece 1 of s_52
        sll $0, 16, $0
        lda $0, piece 0 of s_52
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of b_WORK
        sll $0, 16, $0
        lda $0, piece 2 of b_WORK
        sll $0, 16, $0
        lda $0, piece 1 of b_WORK
        sll $0, 16, $0
        lda $0, piece 0 of b_WORK
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_53
        sll $0, 16, $0
        lda $0, piece 2 of s_53
        sll $0, 16, $0
        lda $0, piece 1 of s_53
        sll $0, 16, $0
        lda $0, piece 0 of s_53
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_bits:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -32($30)
        lda $0, 7($31)
        stq $0, -8($15)
        lda $0, -6($31)
        stq $0, -16($15)
        lda $0, 12($31)
        stq $0, -24($15)
        lda $0, 30000($31)
        stq $0, -32($15)
        lda $0, piece 3 of s_54
        sll $0, 16, $0
        lda $0, piece 2 of s_54
        sll $0, 16, $0
        lda $0, piece 1 of s_54
        sll $0, 16, $0
        lda $0, piece 0 of s_54
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_55
        sll $0, 16, $0
        lda $0, piece 2 of s_55
        sll $0, 16, $0
        lda $0, piece 1 of s_55
        sll $0, 16, $0
        lda $0, piece 0 of s_55
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_56
        sll $0, 16, $0
        lda $0, piece 2 of s_56
        sll $0, 16, $0
        lda $0, piece 1 of s_56
        sll $0, 16, $0
        lda $0, piece 0 of s_56
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        sll $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_57
        sll $0, 16, $0
        lda $0, piece 2 of s_57
        sll $0, 16, $0
        lda $0, piece 1 of s_57
        sll $0, 16, $0
        lda $0, piece 0 of s_57
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 9($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        sra $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_58
        sll $0, 16, $0
        lda $0, piece 2 of s_58
        sll $0, 16, $0
        lda $0, piece 1 of s_58
        sll $0, 16, $0
        lda $0, piece 0 of s_58
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___div
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_59
        sll $0, 16, $0
        lda $0, piece 2 of s_59
        sll $0, 16, $0
        lda $0, piece 1 of s_59
        sll $0, 16, $0
        lda $0, piece 0 of s_59
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        lda $30, -16($30)
        stq $1, 8($30)
        stq $0, 0($30)
        bsr $26, f___mod
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_60
        sll $0, 16, $0
        lda $0, piece 2 of s_60
        sll $0, 16, $0
        lda $0, piece 1 of s_60
        sll $0, 16, $0
        lda $0, piece 0 of s_60
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_61
        sll $0, 16, $0
        lda $0, piece 2 of s_61
        sll $0, 16, $0
        lda $0, piece 1 of s_61
        sll $0, 16, $0
        lda $0, piece 0 of s_61
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        not $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_echo:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_room:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L332
        lda $0, piece 3 of s_62
        sll $0, 16, $0
        lda $0, piece 2 of s_62
        sll $0, 16, $0
        lda $0, piece 1 of s_62
        sll $0, 16, $0
        lda $0, piece 0 of s_62
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L332:
        bsr $26, f_tm_largest
        stq $0, -8($15)
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L334
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_holds
        lda $30, 8($30)
        stq $0, -16($15)
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_may
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L336
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_may
        lda $30, 8($30)
        stq $0, -16($15)
L336:
L334:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L338
        lda $0, piece 3 of s_63
        sll $0, 16, $0
        lda $0, piece 2 of s_63
        sll $0, 16, $0
        lda $0, piece 1 of s_63
        sll $0, 16, $0
        lda $0, piece 0 of s_63
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L338:
        lda $0, piece 3 of s_64
        sll $0, 16, $0
        lda $0, piece 2 of s_64
        sll $0, 16, $0
        lda $0, piece 1 of s_64
        sll $0, 16, $0
        lda $0, piece 0 of s_64
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_66
        sll $0, 16, $0
        lda $0, piece 2 of s_66
        sll $0, 16, $0
        lda $0, piece 1 of s_66
        sll $0, 16, $0
        lda $0, piece 0 of s_66
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_hexin:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -32($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $0, 0($31)
        stq $0, -16($15)
L340:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L341
        bsr $26, f___getc
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L342
        br L340
L342:
        lda $0, -1($31)
        stq $0, -32($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L346
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 57($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L346:
        beq $0, L344
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L345
L344:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 97($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L349
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 102($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L349:
        beq $0, L347
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 87($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L348
L347:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 65($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L352
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 70($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L352:
        beq $0, L350
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 55($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L351
L350:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 46($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L353
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L353:
L351:
L348:
L345:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L355
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
L355:
        br L340
L341:
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_load:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -72($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L357
        bsr $26, f_room
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L357:
        lda $0, 72($31)
        stq $0, -8($15)
        lda $0, piece 3 of s_67
        sll $0, 16, $0
        lda $0, piece 2 of s_67
        sll $0, 16, $0
        lda $0, piece 1 of s_67
        sll $0, 16, $0
        lda $0, piece 0 of s_67
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        stq $0, -16($15)
L359:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L360
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L361
        lda $0, piece 3 of s_68
        sll $0, 16, $0
        lda $0, piece 2 of s_68
        sll $0, 16, $0
        lda $0, piece 1 of s_68
        sll $0, 16, $0
        lda $0, piece 0 of s_68
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L361:
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L359
L360:
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -24($15)
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        stq $0, -32($15)
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 79($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L363
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 77($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L363
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 83($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L363
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 65($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L363:
        stq $0, -40($15)
        ldq $0, -40($15)
        beq $0, L364
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L364
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L364
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L364
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L364:
        stq $0, -40($15)
        lda $0, 0($31)
        stq $0, -48($15)
        ldq $0, -40($15)
        beq $0, L365
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -48($15)
L365:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L367
        lda $0, 0($31)
        stq $0, -64($15)
        ldq $0, -8($15)
        stq $0, -72($15)
L369:
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L371
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 2 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 1 of b_HEADBUF
        sll $0, 16, $0
        lda $0, piece 0 of b_HEADBUF
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -64($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L370:
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -64($15)
        br L369
L371:
L367:
L372:
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L374
        br L373
L374:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L378
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L378:
        beq $0, L376
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L376:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L372
L373:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L381
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L381:
        beq $0, L379
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L382
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_take
        lda $30, 8($30)
L382:
        lda $0, piece 3 of s_69
        sll $0, 16, $0
        lda $0, piece 2 of s_69
        sll $0, 16, $0
        lda $0, piece 1 of s_69
        sll $0, 16, $0
        lda $0, piece 0 of s_69
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L379:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_lock
        lda $30, 8($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 56($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $2, piece 3 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 2 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 1 of g_OWNER
        sll $2, 16, $2
        lda $2, piece 0 of g_OWNER
        stq $0, 0($2)
        lda $0, piece 3 of s_70
        sll $0, 16, $0
        lda $0, piece 2 of s_70
        sll $0, 16, $0
        lda $0, piece 1 of s_70
        sll $0, 16, $0
        lda $0, piece 0 of s_70
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_71
        sll $0, 16, $0
        lda $0, piece 2 of s_71
        sll $0, 16, $0
        lda $0, piece 1 of s_71
        sll $0, 16, $0
        lda $0, piece 0 of s_71
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_72
        sll $0, 16, $0
        lda $0, piece 2 of s_72
        sll $0, 16, $0
        lda $0, piece 1 of s_72
        sll $0, 16, $0
        lda $0, piece 0 of s_72
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_drop:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -40($30)
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_find
        lda $30, 8($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L384
        lda $0, piece 3 of s_73
        sll $0, 16, $0
        lda $0, piece 2 of s_73
        sll $0, 16, $0
        lda $0, piece 1 of s_73
        sll $0, 16, $0
        lda $0, piece 0 of s_73
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L384:
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L386
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        stq $0, -16($15)
L386:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L388
        lda $0, piece 3 of s_74
        sll $0, 16, $0
        lda $0, piece 2 of s_74
        sll $0, 16, $0
        lda $0, piece 1 of s_74
        sll $0, 16, $0
        lda $0, piece 0 of s_74
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L388:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_leave
        lda $30, 8($30)
        lda $0, piece 3 of b_CAB
        sll $0, 16, $0
        lda $0, piece 2 of b_CAB
        sll $0, 16, $0
        lda $0, piece 1 of b_CAB
        sll $0, 16, $0
        lda $0, piece 0 of b_CAB
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
L390:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L391
        lda $0, 0($31)
        stq $0, -32($15)
        lda $0, 5($31)
        stq $0, -40($15)
L392:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L394
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L393:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L392
L394:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L390
L391:
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        stq $0, 0($2)
        lda $0, piece 3 of s_75
        sll $0, 16, $0
        lda $0, piece 2 of s_75
        sll $0, 16, $0
        lda $0, piece 1 of s_75
        sll $0, 16, $0
        lda $0, piece 0 of s_75
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_trial:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -48($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L395
        lda $0, piece 3 of s_76
        sll $0, 16, $0
        lda $0, piece 2 of s_76
        sll $0, 16, $0
        lda $0, piece 1 of s_76
        sll $0, 16, $0
        lda $0, piece 0 of s_76
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L395:
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 100($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -8($15)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1000($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -16($15)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -24($15)
        lda $0, piece 3 of s_77
        sll $0, 16, $0
        lda $0, piece 2 of s_77
        sll $0, 16, $0
        lda $0, piece 1 of s_77
        sll $0, 16, $0
        lda $0, piece 0 of s_77
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        bsr $26, f_tm_list
        lda $0, piece 3 of s_78
        sll $0, 16, $0
        lda $0, piece 2 of s_78
        sll $0, 16, $0
        lda $0, piece 1 of s_78
        sll $0, 16, $0
        lda $0, piece 0 of s_78
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_79
        sll $0, 16, $0
        lda $0, piece 2 of s_79
        sll $0, 16, $0
        lda $0, piece 1 of s_79
        sll $0, 16, $0
        lda $0, piece 0 of s_79
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 9($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_hand
        lda $30, 16($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_whose
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_80
        sll $0, 16, $0
        lda $0, piece 2 of s_80
        sll $0, 16, $0
        lda $0, piece 1 of s_80
        sll $0, 16, $0
        lda $0, piece 0 of s_80
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_81
        sll $0, 16, $0
        lda $0, piece 2 of s_81
        sll $0, 16, $0
        lda $0, piece 1 of s_81
        sll $0, 16, $0
        lda $0, piece 0 of s_81
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_free
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L397
        lda $0, piece 3 of s_82
        sll $0, 16, $0
        lda $0, piece 2 of s_82
        sll $0, 16, $0
        lda $0, piece 1 of s_82
        sll $0, 16, $0
        lda $0, piece 0 of s_82
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br L398
L397:
        lda $0, piece 3 of s_83
        sll $0, 16, $0
        lda $0, piece 2 of s_83
        sll $0, 16, $0
        lda $0, piece 1 of s_83
        sll $0, 16, $0
        lda $0, piece 0 of s_83
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
L398:
        lda $0, piece 3 of s_84
        sll $0, 16, $0
        lda $0, piece 2 of s_84
        sll $0, 16, $0
        lda $0, piece 1 of s_84
        sll $0, 16, $0
        lda $0, piece 0 of s_84
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_end_call
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_85
        sll $0, 16, $0
        lda $0, piece 2 of s_85
        sll $0, 16, $0
        lda $0, piece 1 of s_85
        sll $0, 16, $0
        lda $0, piece 0 of s_85
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_86
        sll $0, 16, $0
        lda $0, piece 2 of s_86
        sll $0, 16, $0
        lda $0, piece 1 of s_86
        sll $0, 16, $0
        lda $0, piece 0 of s_86
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_find
        lda $30, 8($30)
        stq $0, -32($15)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -40($15)
        bsr $26, f_tm_largest
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_inside
        lda $30, 8($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -48($15)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        bsr $26, f_tm_check
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_87
        sll $0, 16, $0
        lda $0, piece 2 of s_87
        sll $0, 16, $0
        lda $0, piece 1 of s_87
        sll $0, 16, $0
        lda $0, piece 0 of s_87
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 23886($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 229($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_leave
        lda $30, 8($30)
        lda $0, 9($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_leave
        lda $30, 8($30)
        lda $0, piece 3 of s_88
        sll $0, 16, $0
        lda $0, piece 2 of s_88
        sll $0, 16, $0
        lda $0, piece 1 of s_88
        sll $0, 16, $0
        lda $0, piece 0 of s_88
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_tm_check
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_89
        sll $0, 16, $0
        lda $0, piece 2 of s_89
        sll $0, 16, $0
        lda $0, piece 1 of s_89
        sll $0, 16, $0
        lda $0, piece 0 of s_89
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        bsr $26, f_tm_list
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_circuits:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -88($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L399
        lda $0, piece 3 of s_90
        sll $0, 16, $0
        lda $0, piece 2 of s_90
        sll $0, 16, $0
        lda $0, piece 1 of s_90
        sll $0, 16, $0
        lda $0, piece 0 of s_90
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L399:
        lda $0, piece 3 of s_91
        sll $0, 16, $0
        lda $0, piece 2 of s_91
        sll $0, 16, $0
        lda $0, piece 1 of s_91
        sll $0, 16, $0
        lda $0, piece 0 of s_91
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_new
        lda $30, 16($30)
        stq $0, -8($15)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_list
        lda $30, 8($30)
        lda $0, piece 3 of s_92
        sll $0, 16, $0
        lda $0, piece 2 of s_92
        sll $0, 16, $0
        lda $0, piece 1 of s_92
        sll $0, 16, $0
        lda $0, piece 0 of s_92
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_93
        sll $0, 16, $0
        lda $0, piece 2 of s_93
        sll $0, 16, $0
        lda $0, piece 1 of s_93
        sll $0, 16, $0
        lda $0, piece 0 of s_93
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 12($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $0, piece 3 of s_94
        sll $0, 16, $0
        lda $0, piece 2 of s_94
        sll $0, 16, $0
        lda $0, piece 1 of s_94
        sll $0, 16, $0
        lda $0, piece 0 of s_94
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_95
        sll $0, 16, $0
        lda $0, piece 2 of s_95
        sll $0, 16, $0
        lda $0, piece 1 of s_95
        sll $0, 16, $0
        lda $0, piece 0 of s_95
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_new
        lda $30, 16($30)
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $0, piece 3 of s_96
        sll $0, 16, $0
        lda $0, piece 2 of s_96
        sll $0, 16, $0
        lda $0, piece 1 of s_96
        sll $0, 16, $0
        lda $0, piece 0 of s_96
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_get
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -24($15)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -32($15)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -40($15)
        lda $0, 0($31)
        stq $0, -48($15)
        lda $0, 8($31)
        stq $0, -80($15)
L401:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -80($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L403
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 255($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        stq $0, 0($1)
L402:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -48($15)
        br L401
L403:
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_new
        lda $30, 16($30)
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 13($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $0, 0($31)
        stq $0, -64($15)
        lda $0, 0($31)
        stq $0, -48($15)
        lda $0, 8($31)
        stq $0, -88($15)
L404:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -88($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L406
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        xor $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L407
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -64($15)
L407:
L405:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -48($15)
        br L404
L406:
        lda $0, piece 3 of s_97
        sll $0, 16, $0
        lda $0, piece 2 of s_97
        sll $0, 16, $0
        lda $0, piece 1 of s_97
        sll $0, 16, $0
        lda $0, piece 0 of s_97
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_98
        sll $0, 16, $0
        lda $0, piece 2 of s_98
        sll $0, 16, $0
        lda $0, piece 1 of s_98
        sll $0, 16, $0
        lda $0, piece 0 of s_98
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -40($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_99
        sll $0, 16, $0
        lda $0, piece 2 of s_99
        sll $0, 16, $0
        lda $0, piece 1 of s_99
        sll $0, 16, $0
        lda $0, piece 0 of s_99
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 56($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_22
        sll $0, 16, $0
        lda $0, piece 2 of s_22
        sll $0, 16, $0
        lda $0, piece 1 of s_22
        sll $0, 16, $0
        lda $0, piece 0 of s_22
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_100
        sll $0, 16, $0
        lda $0, piece 2 of s_100
        sll $0, 16, $0
        lda $0, piece 1 of s_100
        sll $0, 16, $0
        lda $0, piece 0 of s_100
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 9($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        lda $0, piece 3 of s_101
        sll $0, 16, $0
        lda $0, piece 2 of s_101
        sll $0, 16, $0
        lda $0, piece 1 of s_101
        sll $0, 16, $0
        lda $0, piece 0 of s_101
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L409
        lda $0, piece 3 of s_102
        sll $0, 16, $0
        lda $0, piece 2 of s_102
        sll $0, 16, $0
        lda $0, piece 1 of s_102
        sll $0, 16, $0
        lda $0, piece 0 of s_102
        br L410
L409:
        lda $0, piece 3 of s_103
        sll $0, 16, $0
        lda $0, piece 2 of s_103
        sll $0, 16, $0
        lda $0, piece 1 of s_103
        sll $0, 16, $0
        lda $0, piece 0 of s_103
L410:
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_set
        lda $30, 40($30)
        lda $0, piece 3 of s_104
        sll $0, 16, $0
        lda $0, piece 2 of s_104
        sll $0, 16, $0
        lda $0, piece 1 of s_104
        sll $0, 16, $0
        lda $0, piece 0 of s_104
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L411
        lda $0, piece 3 of s_102
        sll $0, 16, $0
        lda $0, piece 2 of s_102
        sll $0, 16, $0
        lda $0, piece 1 of s_102
        sll $0, 16, $0
        lda $0, piece 0 of s_102
        br L412
L411:
        lda $0, piece 3 of s_103
        sll $0, 16, $0
        lda $0, piece 2 of s_103
        sll $0, 16, $0
        lda $0, piece 1 of s_103
        sll $0, 16, $0
        lda $0, piece 0 of s_103
L412:
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 3($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_give
        lda $30, 40($30)
        stq $0, -72($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_put
        lda $30, 24($30)
        lda $0, piece 3 of s_105
        sll $0, 16, $0
        lda $0, piece 2 of s_105
        sll $0, 16, $0
        lda $0, piece 1 of s_105
        sll $0, 16, $0
        lda $0, piece 0 of s_105
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_vt_run
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L413
        lda $0, piece 3 of s_102
        sll $0, 16, $0
        lda $0, piece 2 of s_102
        sll $0, 16, $0
        lda $0, piece 1 of s_102
        sll $0, 16, $0
        lda $0, piece 0 of s_102
        br L414
L413:
        lda $0, piece 3 of s_103
        sll $0, 16, $0
        lda $0, piece 2 of s_103
        sll $0, 16, $0
        lda $0, piece 1 of s_103
        sll $0, 16, $0
        lda $0, piece 0 of s_103
L414:
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_leave
        lda $30, 8($30)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_leave
        lda $30, 8($30)
        lda $0, piece 3 of s_106
        sll $0, 16, $0
        lda $0, piece 2 of s_106
        sll $0, 16, $0
        lda $0, piece 1 of s_106
        sll $0, 16, $0
        lda $0, piece 0 of s_106
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_tm_check
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_107
        sll $0, 16, $0
        lda $0, piece 2 of s_107
        sll $0, 16, $0
        lda $0, piece 1 of s_107
        sll $0, 16, $0
        lda $0, piece 0 of s_107
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_listing:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        stq $0, -24($15)
L415:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L417
        lda $0, piece 3 of b_CAB
        sll $0, 16, $0
        lda $0, piece 2 of b_CAB
        sll $0, 16, $0
        lda $0, piece 1 of b_CAB
        sll $0, 16, $0
        lda $0, piece 0 of b_CAB
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        lda $0, piece 3 of s_40
        sll $0, 16, $0
        lda $0, piece 2 of s_40
        sll $0, 16, $0
        lda $0, piece 1 of s_40
        sll $0, 16, $0
        lda $0, piece 0 of s_40
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_pad
        lda $30, 16($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 6($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_pad
        lda $30, 16($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
L416:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L415
L417:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_selftest:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, piece 3 of s_108
        sll $0, 16, $0
        lda $0, piece 2 of s_108
        sll $0, 16, $0
        lda $0, piece 1 of s_108
        sll $0, 16, $0
        lda $0, piece 0 of s_108
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        stq $0, -8($15)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        stq $0, -24($15)
L418:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L420
        lda $0, piece 3 of b_CAB
        sll $0, 16, $0
        lda $0, piece 2 of b_CAB
        sll $0, 16, $0
        lda $0, piece 1 of b_CAB
        sll $0, 16, $0
        lda $0, piece 0 of b_CAB
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 5($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        mulq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L423
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_109
        sll $0, 16, $0
        lda $0, piece 2 of s_109
        sll $0, 16, $0
        lda $0, piece 1 of s_109
        sll $0, 16, $0
        lda $0, piece 0 of s_109
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L423:
        beq $0, L421
        lda $0, piece 3 of s_40
        sll $0, 16, $0
        lda $0, piece 2 of s_40
        sll $0, 16, $0
        lda $0, piece 1 of s_40
        sll $0, 16, $0
        lda $0, piece 0 of s_40
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_pad
        lda $30, 16($30)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_110
        sll $0, 16, $0
        lda $0, piece 2 of s_110
        sll $0, 16, $0
        lda $0, piece 1 of s_110
        sll $0, 16, $0
        lda $0, piece 0 of s_110
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_run
        lda $30, 16($30)
L421:
L419:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L418
L420:
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_readline:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -16($30)
        lda $0, 0($31)
        stq $0, -8($15)
L424:
        bsr $26, f___getc
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L426
        br L424
L426:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 13($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L428
        br L425
L428:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L432
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 127($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L432:
        beq $0, L430
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
        beq $0, L433
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -8($15)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        lda $0, 8($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
L433:
        br L424
L430:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L437
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 78($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L437:
        beq $0, L435
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
L435:
        br L424
L425:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        bsr $26, f_nl
        ldq $0, -8($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_command:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $30, -24($30)
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        stq $0, -8($15)
L438:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L440
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L440:
        beq $0, L439
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L438
L439:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L441
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L443:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L444
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L443
L444:
L441:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L445
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L445:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_111
        sll $0, 16, $0
        lda $0, piece 2 of s_111
        sll $0, 16, $0
        lda $0, piece 1 of s_111
        sll $0, 16, $0
        lda $0, piece 0 of s_111
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L447
        lda $0, piece 3 of s_112
        sll $0, 16, $0
        lda $0, piece 2 of s_112
        sll $0, 16, $0
        lda $0, piece 1 of s_112
        sll $0, 16, $0
        lda $0, piece 0 of s_112
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_114
        sll $0, 16, $0
        lda $0, piece 2 of s_114
        sll $0, 16, $0
        lda $0, piece 1 of s_114
        sll $0, 16, $0
        lda $0, piece 0 of s_114
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_115
        sll $0, 16, $0
        lda $0, piece 2 of s_115
        sll $0, 16, $0
        lda $0, piece 1 of s_115
        sll $0, 16, $0
        lda $0, piece 0 of s_115
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_116
        sll $0, 16, $0
        lda $0, piece 2 of s_116
        sll $0, 16, $0
        lda $0, piece 1 of s_116
        sll $0, 16, $0
        lda $0, piece 0 of s_116
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_117
        sll $0, 16, $0
        lda $0, piece 2 of s_117
        sll $0, 16, $0
        lda $0, piece 1 of s_117
        sll $0, 16, $0
        lda $0, piece 0 of s_117
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_118
        sll $0, 16, $0
        lda $0, piece 2 of s_118
        sll $0, 16, $0
        lda $0, piece 1 of s_118
        sll $0, 16, $0
        lda $0, piece 0 of s_118
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_119
        sll $0, 16, $0
        lda $0, piece 2 of s_119
        sll $0, 16, $0
        lda $0, piece 1 of s_119
        sll $0, 16, $0
        lda $0, piece 0 of s_119
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_120
        sll $0, 16, $0
        lda $0, piece 2 of s_120
        sll $0, 16, $0
        lda $0, piece 1 of s_120
        sll $0, 16, $0
        lda $0, piece 0 of s_120
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_121
        sll $0, 16, $0
        lda $0, piece 2 of s_121
        sll $0, 16, $0
        lda $0, piece 1 of s_121
        sll $0, 16, $0
        lda $0, piece 0 of s_121
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_122
        sll $0, 16, $0
        lda $0, piece 2 of s_122
        sll $0, 16, $0
        lda $0, piece 1 of s_122
        sll $0, 16, $0
        lda $0, piece 0 of s_122
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_123
        sll $0, 16, $0
        lda $0, piece 2 of s_123
        sll $0, 16, $0
        lda $0, piece 1 of s_123
        sll $0, 16, $0
        lda $0, piece 0 of s_123
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_124
        sll $0, 16, $0
        lda $0, piece 2 of s_124
        sll $0, 16, $0
        lda $0, piece 1 of s_124
        sll $0, 16, $0
        lda $0, piece 0 of s_124
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L447:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_125
        sll $0, 16, $0
        lda $0, piece 2 of s_125
        sll $0, 16, $0
        lda $0, piece 1 of s_125
        sll $0, 16, $0
        lda $0, piece 0 of s_125
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L449
        bsr $26, f_listing
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L449:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_126
        sll $0, 16, $0
        lda $0, piece 2 of s_126
        sll $0, 16, $0
        lda $0, piece 1 of s_126
        sll $0, 16, $0
        lda $0, piece 0 of s_126
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L451
        bsr $26, f_selftest
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L451:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_127
        sll $0, 16, $0
        lda $0, piece 2 of s_127
        sll $0, 16, $0
        lda $0, piece 1 of s_127
        sll $0, 16, $0
        lda $0, piece 0 of s_127
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L453
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L453:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_128
        sll $0, 16, $0
        lda $0, piece 2 of s_128
        sll $0, 16, $0
        lda $0, piece 1 of s_128
        sll $0, 16, $0
        lda $0, piece 0 of s_128
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L455
        bsr $26, f_room
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L455:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_129
        sll $0, 16, $0
        lda $0, piece 2 of s_129
        sll $0, 16, $0
        lda $0, piece 1 of s_129
        sll $0, 16, $0
        lda $0, piece 0 of s_129
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L457
        bsr $26, f_load
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L457:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_130
        sll $0, 16, $0
        lda $0, piece 2 of s_130
        sll $0, 16, $0
        lda $0, piece 1 of s_130
        sll $0, 16, $0
        lda $0, piece 0 of s_130
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L459
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_drop
        lda $30, 8($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L459:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_131
        sll $0, 16, $0
        lda $0, piece 2 of s_131
        sll $0, 16, $0
        lda $0, piece 1 of s_131
        sll $0, 16, $0
        lda $0, piece 0 of s_131
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L461
        bsr $26, f_tm_list
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L461:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_132
        sll $0, 16, $0
        lda $0, piece 2 of s_132
        sll $0, 16, $0
        lda $0, piece 1 of s_132
        sll $0, 16, $0
        lda $0, piece 0 of s_132
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L463
        bsr $26, f_tm_check
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_107
        sll $0, 16, $0
        lda $0, piece 2 of s_107
        sll $0, 16, $0
        lda $0, piece 1 of s_107
        sll $0, 16, $0
        lda $0, piece 0 of s_107
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L463:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_133
        sll $0, 16, $0
        lda $0, piece 2 of s_133
        sll $0, 16, $0
        lda $0, piece 1 of s_133
        sll $0, 16, $0
        lda $0, piece 0 of s_133
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L465
        bsr $26, f_trial
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L465:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_134
        sll $0, 16, $0
        lda $0, piece 2 of s_134
        sll $0, 16, $0
        lda $0, piece 1 of s_134
        sll $0, 16, $0
        lda $0, piece 0 of s_134
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L467
        bsr $26, f_circuits
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L467:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_135
        sll $0, 16, $0
        lda $0, piece 2 of s_135
        sll $0, 16, $0
        lda $0, piece 1 of s_135
        sll $0, 16, $0
        lda $0, piece 0 of s_135
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        bne $0, L471
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_136
        sll $0, 16, $0
        lda $0, piece 2 of s_136
        sll $0, 16, $0
        lda $0, piece 1 of s_136
        sll $0, 16, $0
        lda $0, piece 0 of s_136
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
L471:
        beq $0, L469
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_find
        lda $30, 8($30)
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L472
        lda $0, piece 3 of s_73
        sll $0, 16, $0
        lda $0, piece 2 of s_73
        sll $0, 16, $0
        lda $0, piece 1 of s_73
        sll $0, 16, $0
        lda $0, piece 0 of s_73
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br L473
L472:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_136
        sll $0, 16, $0
        lda $0, piece 2 of s_136
        sll $0, 16, $0
        lda $0, piece 1 of s_136
        sll $0, 16, $0
        lda $0, piece 0 of s_136
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L474
        lda $0, piece 3 of s_137
        sll $0, 16, $0
        lda $0, piece 2 of s_137
        sll $0, 16, $0
        lda $0, piece 1 of s_137
        sll $0, 16, $0
        lda $0, piece 0 of s_137
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_138
        sll $0, 16, $0
        lda $0, piece 2 of s_138
        sll $0, 16, $0
        lda $0, piece 1 of s_138
        sll $0, 16, $0
        lda $0, piece 0 of s_138
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_139
        sll $0, 16, $0
        lda $0, piece 2 of s_139
        sll $0, 16, $0
        lda $0, piece 1 of s_139
        sll $0, 16, $0
        lda $0, piece 0 of s_139
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 16($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br L475
L474:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L476
        lda $0, piece 3 of s_140
        sll $0, 16, $0
        lda $0, piece 2 of s_140
        sll $0, 16, $0
        lda $0, piece 1 of s_140
        sll $0, 16, $0
        lda $0, piece 0 of s_140
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br L477
L476:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 24($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
L477:
L475:
L473:
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L469:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        stq $0, -16($15)
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_141
        sll $0, 16, $0
        lda $0, piece 2 of s_141
        sll $0, 16, $0
        lda $0, piece 1 of s_141
        sll $0, 16, $0
        lda $0, piece 0 of s_141
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L478
        ldq $0, -8($15)
        stq $0, -16($15)
L480:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L482
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L482:
        beq $0, L481
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L480
L481:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L483
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L483:
L478:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_find
        lda $30, 8($30)
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L485
        lda $0, piece 3 of s_142
        sll $0, 16, $0
        lda $0, piece 2 of s_142
        sll $0, 16, $0
        lda $0, piece 1 of s_142
        sll $0, 16, $0
        lda $0, piece 0 of s_142
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L485:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_run
        lda $30, 16($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
f_main:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, piece 3 of s_143
        sll $0, 16, $0
        lda $0, piece 2 of s_143
        sll $0, 16, $0
        lda $0, piece 1 of s_143
        sll $0, 16, $0
        lda $0, piece 0 of s_143
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_144
        sll $0, 16, $0
        lda $0, piece 2 of s_144
        sll $0, 16, $0
        lda $0, piece 1 of s_144
        sll $0, 16, $0
        lda $0, piece 0 of s_144
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_145
        sll $0, 16, $0
        lda $0, piece 2 of s_145
        sll $0, 16, $0
        lda $0, piece 1 of s_145
        sll $0, 16, $0
        lda $0, piece 0 of s_145
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_146
        sll $0, 16, $0
        lda $0, piece 2 of s_146
        sll $0, 16, $0
        lda $0, piece 1 of s_146
        sll $0, 16, $0
        lda $0, piece 0 of s_146
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_147
        sll $0, 16, $0
        lda $0, piece 2 of s_147
        sll $0, 16, $0
        lda $0, piece 1 of s_147
        sll $0, 16, $0
        lda $0, piece 0 of s_147
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_144
        sll $0, 16, $0
        lda $0, piece 2 of s_144
        sll $0, 16, $0
        lda $0, piece 1 of s_144
        sll $0, 16, $0
        lda $0, piece 0 of s_144
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_148
        sll $0, 16, $0
        lda $0, piece 2 of s_148
        sll $0, 16, $0
        lda $0, piece 1 of s_148
        sll $0, 16, $0
        lda $0, piece 0 of s_148
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_149
        sll $0, 16, $0
        lda $0, piece 2 of s_149
        sll $0, 16, $0
        lda $0, piece 1 of s_149
        sll $0, 16, $0
        lda $0, piece 0 of s_149
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_150
        sll $0, 16, $0
        lda $0, piece 2 of s_150
        sll $0, 16, $0
        lda $0, piece 1 of s_150
        sll $0, 16, $0
        lda $0, piece 0 of s_150
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_152
        sll $0, 16, $0
        lda $0, piece 2 of s_152
        sll $0, 16, $0
        lda $0, piece 1 of s_152
        sll $0, 16, $0
        lda $0, piece 0 of s_152
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_hello
        sll $0, 16, $0
        lda $0, piece 2 of f_hello
        sll $0, 16, $0
        lda $0, piece 1 of f_hello
        sll $0, 16, $0
        lda $0, piece 0 of f_hello
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_153
        sll $0, 16, $0
        lda $0, piece 2 of s_153
        sll $0, 16, $0
        lda $0, piece 1 of s_153
        sll $0, 16, $0
        lda $0, piece 0 of s_153
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_154
        sll $0, 16, $0
        lda $0, piece 2 of s_154
        sll $0, 16, $0
        lda $0, piece 1 of s_154
        sll $0, 16, $0
        lda $0, piece 0 of s_154
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_primes
        sll $0, 16, $0
        lda $0, piece 2 of f_primes
        sll $0, 16, $0
        lda $0, piece 1 of f_primes
        sll $0, 16, $0
        lda $0, piece 0 of f_primes
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_155
        sll $0, 16, $0
        lda $0, piece 2 of s_155
        sll $0, 16, $0
        lda $0, piece 1 of s_155
        sll $0, 16, $0
        lda $0, piece 0 of s_155
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_156
        sll $0, 16, $0
        lda $0, piece 2 of s_156
        sll $0, 16, $0
        lda $0, piece 1 of s_156
        sll $0, 16, $0
        lda $0, piece 0 of s_156
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_fib
        sll $0, 16, $0
        lda $0, piece 2 of f_fib
        sll $0, 16, $0
        lda $0, piece 1 of f_fib
        sll $0, 16, $0
        lda $0, piece 0 of f_fib
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_157
        sll $0, 16, $0
        lda $0, piece 2 of s_157
        sll $0, 16, $0
        lda $0, piece 1 of s_157
        sll $0, 16, $0
        lda $0, piece 0 of s_157
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_158
        sll $0, 16, $0
        lda $0, piece 2 of s_158
        sll $0, 16, $0
        lda $0, piece 1 of s_158
        sll $0, 16, $0
        lda $0, piece 0 of s_158
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_total
        sll $0, 16, $0
        lda $0, piece 2 of f_total
        sll $0, 16, $0
        lda $0, piece 1 of f_total
        sll $0, 16, $0
        lda $0, piece 0 of f_total
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_159
        sll $0, 16, $0
        lda $0, piece 2 of s_159
        sll $0, 16, $0
        lda $0, piece 1 of s_159
        sll $0, 16, $0
        lda $0, piece 0 of s_159
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_160
        sll $0, 16, $0
        lda $0, piece 2 of s_160
        sll $0, 16, $0
        lda $0, piece 1 of s_160
        sll $0, 16, $0
        lda $0, piece 0 of s_160
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_hanoi
        sll $0, 16, $0
        lda $0, piece 2 of f_hanoi
        sll $0, 16, $0
        lda $0, piece 1 of f_hanoi
        sll $0, 16, $0
        lda $0, piece 0 of f_hanoi
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_161
        sll $0, 16, $0
        lda $0, piece 2 of s_161
        sll $0, 16, $0
        lda $0, piece 1 of s_161
        sll $0, 16, $0
        lda $0, piece 0 of s_161
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_162
        sll $0, 16, $0
        lda $0, piece 2 of s_162
        sll $0, 16, $0
        lda $0, piece 1 of s_162
        sll $0, 16, $0
        lda $0, piece 0 of s_162
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_sort
        sll $0, 16, $0
        lda $0, piece 2 of f_sort
        sll $0, 16, $0
        lda $0, piece 1 of f_sort
        sll $0, 16, $0
        lda $0, piece 0 of f_sort
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_163
        sll $0, 16, $0
        lda $0, piece 2 of s_163
        sll $0, 16, $0
        lda $0, piece 1 of s_163
        sll $0, 16, $0
        lda $0, piece 0 of s_163
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_164
        sll $0, 16, $0
        lda $0, piece 2 of s_164
        sll $0, 16, $0
        lda $0, piece 1 of s_164
        sll $0, 16, $0
        lda $0, piece 0 of s_164
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_bits
        sll $0, 16, $0
        lda $0, piece 2 of f_bits
        sll $0, 16, $0
        lda $0, piece 1 of f_bits
        sll $0, 16, $0
        lda $0, piece 0 of f_bits
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_109
        sll $0, 16, $0
        lda $0, piece 2 of s_109
        sll $0, 16, $0
        lda $0, piece 1 of s_109
        sll $0, 16, $0
        lda $0, piece 0 of s_109
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_151
        sll $0, 16, $0
        lda $0, piece 2 of s_151
        sll $0, 16, $0
        lda $0, piece 1 of s_151
        sll $0, 16, $0
        lda $0, piece 0 of s_151
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_165
        sll $0, 16, $0
        lda $0, piece 2 of s_165
        sll $0, 16, $0
        lda $0, piece 1 of s_165
        sll $0, 16, $0
        lda $0, piece 0 of s_165
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of f_echo
        sll $0, 16, $0
        lda $0, piece 2 of f_echo
        sll $0, 16, $0
        lda $0, piece 1 of f_echo
        sll $0, 16, $0
        lda $0, piece 0 of f_echo
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        bsr $26, f_nl
        lda $0, piece 3 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 2 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 1 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 0 of b_SLOTS
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 4($31)
        sll $0, 16, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_start
        lda $30, 16($30)
        lda $0, piece 3 of s_166
        sll $0, 16, $0
        lda $0, piece 2 of s_166
        sll $0, 16, $0
        lda $0, piece 1 of s_166
        sll $0, 16, $0
        lda $0, piece 0 of s_166
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_0
        sll $0, 16, $0
        lda $0, piece 2 of s_0
        sll $0, 16, $0
        lda $0, piece 1 of s_0
        sll $0, 16, $0
        lda $0, piece 0 of s_0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_167
        sll $0, 16, $0
        lda $0, piece 2 of s_167
        sll $0, 16, $0
        lda $0, piece 1 of s_167
        sll $0, 16, $0
        lda $0, piece 0 of s_167
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $2, piece 3 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 2 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 1 of g_COUNT
        sll $2, 16, $2
        lda $2, piece 0 of g_COUNT
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_168
        sll $0, 16, $0
        lda $0, piece 2 of s_168
        sll $0, 16, $0
        lda $0, piece 1 of s_168
        sll $0, 16, $0
        lda $0, piece 0 of s_168
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_169
        sll $0, 16, $0
        lda $0, piece 2 of s_169
        sll $0, 16, $0
        lda $0, piece 1 of s_169
        sll $0, 16, $0
        lda $0, piece 0 of s_169
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $2, piece 3 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 2 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 1 of g_TM_BYTES
        sll $2, 16, $2
        lda $2, piece 0 of g_TM_BYTES
        ldq $0, 0($2)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_170
        sll $0, 16, $0
        lda $0, piece 2 of s_170
        sll $0, 16, $0
        lda $0, piece 1 of s_170
        sll $0, 16, $0
        lda $0, piece 0 of s_170
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        bsr $26, f_selftest
L487:
        lda $0, piece 3 of s_171
        sll $0, 16, $0
        lda $0, piece 2 of s_171
        sll $0, 16, $0
        lda $0, piece 1 of s_171
        sll $0, 16, $0
        lda $0, piece 0 of s_171
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_readline
        bsr $26, f_command
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L489
        br L488
L489:
        br L487
L488:
        lda $0, piece 3 of s_172
        sll $0, 16, $0
        lda $0, piece 2 of s_172
        sll $0, 16, $0
        lda $0, piece 1 of s_172
        sll $0, 16, $0
        lda $0, piece 0 of s_172
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br halted
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
        .balign 8
s_0:
        .ascii "DEC Alpha (EV67)"; .byte 0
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
