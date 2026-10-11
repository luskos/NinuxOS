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
f_puts:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
L149:
        ldq $0, 16($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L150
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
        br L149
L150:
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
        beq $0, L151
        lda $0, 45($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, 16($15)
        negq $0, $0
        stq $0, 16($15)
L151:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L153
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
L153:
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
L155:
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L157
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L157:
        beq $0, L156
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
        br L155
L156:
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
L158:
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
        beq $0, L159
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L158
L159:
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
L160:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L162
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
L161:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L160
L162:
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
        beq $0, L163
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L163:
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
L165:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L167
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
        beq $0, L168
        ldq $0, -16($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L168:
L166:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L165
L167:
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
        beq $0, L170
        ldq $0, 24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_24
        sll $0, 16, $0
        lda $0, piece 2 of s_24
        sll $0, 16, $0
        lda $0, piece 1 of s_24
        sll $0, 16, $0
        lda $0, piece 0 of s_24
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
L170:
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
        lda $0, piece 3 of s_25
        sll $0, 16, $0
        lda $0, piece 2 of s_25
        sll $0, 16, $0
        lda $0, piece 1 of s_25
        sll $0, 16, $0
        lda $0, piece 0 of s_25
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
        lda $0, piece 3 of s_26
        sll $0, 16, $0
        lda $0, piece 2 of s_26
        sll $0, 16, $0
        lda $0, piece 1 of s_26
        sll $0, 16, $0
        lda $0, piece 0 of s_26
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 2($31)
        stq $0, -8($15)
        lda $0, 100($31)
        stq $0, -32($15)
L172:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L174
        lda $0, 2($31)
        stq $0, -16($15)
        lda $0, 1($31)
        stq $0, -24($15)
L175:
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
        beq $0, L176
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
        beq $0, L177
        lda $0, 0($31)
        stq $0, -24($15)
        br L176
L177:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L175
L176:
        ldq $0, -24($15)
        beq $0, L179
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
L179:
L173:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L172
L174:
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
        lda $0, piece 3 of s_27
        sll $0, 16, $0
        lda $0, piece 2 of s_27
        sll $0, 16, $0
        lda $0, piece 1 of s_27
        sll $0, 16, $0
        lda $0, piece 0 of s_27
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
L181:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L183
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
L182:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L181
L183:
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
L184:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L186
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L185:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L184
L186:
        lda $0, piece 3 of s_28
        sll $0, 16, $0
        lda $0, piece 2 of s_28
        sll $0, 16, $0
        lda $0, piece 1 of s_28
        sll $0, 16, $0
        lda $0, piece 0 of s_28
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
        beq $0, L187
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L187:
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
        lda $0, piece 3 of s_29
        sll $0, 16, $0
        lda $0, piece 2 of s_29
        sll $0, 16, $0
        lda $0, piece 1 of s_29
        sll $0, 16, $0
        lda $0, piece 0 of s_29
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
        lda $0, piece 3 of s_30
        sll $0, 16, $0
        lda $0, piece 2 of s_30
        sll $0, 16, $0
        lda $0, piece 1 of s_30
        sll $0, 16, $0
        lda $0, piece 0 of s_30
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
        beq $0, L189
        lda $0, piece 3 of s_31
        sll $0, 16, $0
        lda $0, piece 2 of s_31
        sll $0, 16, $0
        lda $0, piece 1 of s_31
        sll $0, 16, $0
        lda $0, piece 0 of s_31
        stq $0, 16($15)
L189:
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
        beq $0, L191
        lda $0, 31($31)
        stq $0, -8($15)
L191:
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        stq $0, -40($15)
L193:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L195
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
L194:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L193
L195:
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
L196:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L198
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
L199:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L201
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
        beq $0, L202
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
L202:
L200:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L199
L201:
L197:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L196
L198:
        lda $0, piece 3 of s_32
        sll $0, 16, $0
        lda $0, piece 2 of s_32
        sll $0, 16, $0
        lda $0, piece 1 of s_32
        sll $0, 16, $0
        lda $0, piece 0 of s_32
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
        lda $0, piece 3 of s_33
        sll $0, 16, $0
        lda $0, piece 2 of s_33
        sll $0, 16, $0
        lda $0, piece 1 of s_33
        sll $0, 16, $0
        lda $0, piece 0 of s_33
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
        lda $0, piece 3 of s_34
        sll $0, 16, $0
        lda $0, piece 2 of s_34
        sll $0, 16, $0
        lda $0, piece 1 of s_34
        sll $0, 16, $0
        lda $0, piece 0 of s_34
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_35
        sll $0, 16, $0
        lda $0, piece 2 of s_35
        sll $0, 16, $0
        lda $0, piece 1 of s_35
        sll $0, 16, $0
        lda $0, piece 0 of s_35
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
        lda $0, piece 3 of s_36
        sll $0, 16, $0
        lda $0, piece 2 of s_36
        sll $0, 16, $0
        lda $0, piece 1 of s_36
        sll $0, 16, $0
        lda $0, piece 0 of s_36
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
        lda $0, piece 3 of s_37
        sll $0, 16, $0
        lda $0, piece 2 of s_37
        sll $0, 16, $0
        lda $0, piece 1 of s_37
        sll $0, 16, $0
        lda $0, piece 0 of s_37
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
        lda $0, piece 3 of s_38
        sll $0, 16, $0
        lda $0, piece 2 of s_38
        sll $0, 16, $0
        lda $0, piece 1 of s_38
        sll $0, 16, $0
        lda $0, piece 0 of s_38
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
        lda $0, piece 3 of s_39
        sll $0, 16, $0
        lda $0, piece 2 of s_39
        sll $0, 16, $0
        lda $0, piece 1 of s_39
        sll $0, 16, $0
        lda $0, piece 0 of s_39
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
        lda $0, piece 3 of s_41
        sll $0, 16, $0
        lda $0, piece 2 of s_41
        sll $0, 16, $0
        lda $0, piece 1 of s_41
        sll $0, 16, $0
        lda $0, piece 0 of s_41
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
        beq $0, L204
        lda $0, piece 3 of s_42
        sll $0, 16, $0
        lda $0, piece 2 of s_42
        sll $0, 16, $0
        lda $0, piece 1 of s_42
        sll $0, 16, $0
        lda $0, piece 0 of s_42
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
L204:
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
        beq $0, L206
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
        beq $0, L208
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
L208:
L206:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 64($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L210
        lda $0, piece 3 of s_43
        sll $0, 16, $0
        lda $0, piece 2 of s_43
        sll $0, 16, $0
        lda $0, piece 1 of s_43
        sll $0, 16, $0
        lda $0, piece 0 of s_43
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
L210:
        lda $0, piece 3 of s_44
        sll $0, 16, $0
        lda $0, piece 2 of s_44
        sll $0, 16, $0
        lda $0, piece 1 of s_44
        sll $0, 16, $0
        lda $0, piece 0 of s_44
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
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_46
        sll $0, 16, $0
        lda $0, piece 2 of s_46
        sll $0, 16, $0
        lda $0, piece 1 of s_46
        sll $0, 16, $0
        lda $0, piece 0 of s_46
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
L212:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L213
        bsr $26, f___getc
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L214
        br L212
L214:
        lda $0, -1($31)
        stq $0, -32($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L218
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 57($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L218:
        beq $0, L216
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L217
L216:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 97($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L221
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 102($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L221:
        beq $0, L219
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 87($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L220
L219:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 65($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L224
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 70($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L224:
        beq $0, L222
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 55($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L223
L222:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 46($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L225
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L225:
L223:
L220:
L217:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L227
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
L227:
        br L212
L213:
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
        beq $0, L229
        bsr $26, f_room
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L229:
        lda $0, 72($31)
        stq $0, -8($15)
        lda $0, piece 3 of s_47
        sll $0, 16, $0
        lda $0, piece 2 of s_47
        sll $0, 16, $0
        lda $0, piece 1 of s_47
        sll $0, 16, $0
        lda $0, piece 0 of s_47
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 0($31)
        stq $0, -16($15)
L231:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L232
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L233
        lda $0, piece 3 of s_48
        sll $0, 16, $0
        lda $0, piece 2 of s_48
        sll $0, 16, $0
        lda $0, piece 1 of s_48
        sll $0, 16, $0
        lda $0, piece 0 of s_48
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
L233:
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
        br L231
L232:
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
        beq $0, L235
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
        beq $0, L235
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
        beq $0, L235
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
L235:
        stq $0, -40($15)
        ldq $0, -40($15)
        beq $0, L236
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
        beq $0, L236
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L236
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L236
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
L236:
        stq $0, -40($15)
        lda $0, 0($31)
        stq $0, -48($15)
        ldq $0, -40($15)
        beq $0, L237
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
L237:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L239
        lda $0, 0($31)
        stq $0, -64($15)
        ldq $0, -8($15)
        stq $0, -72($15)
L241:
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -72($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L243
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
L242:
        ldq $0, -64($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -64($15)
        br L241
L243:
L239:
L244:
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L246
        br L245
L246:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L250
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L250:
        beq $0, L248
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
L248:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L244
L245:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L253
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L253:
        beq $0, L251
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L254
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_take
        lda $30, 8($30)
L254:
        lda $0, piece 3 of s_49
        sll $0, 16, $0
        lda $0, piece 2 of s_49
        sll $0, 16, $0
        lda $0, piece 1 of s_49
        sll $0, 16, $0
        lda $0, piece 0 of s_49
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
L251:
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
        lda $0, piece 3 of s_50
        sll $0, 16, $0
        lda $0, piece 2 of s_50
        sll $0, 16, $0
        lda $0, piece 1 of s_50
        sll $0, 16, $0
        lda $0, piece 0 of s_50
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
        lda $0, piece 3 of s_51
        sll $0, 16, $0
        lda $0, piece 2 of s_51
        sll $0, 16, $0
        lda $0, piece 1 of s_51
        sll $0, 16, $0
        lda $0, piece 0 of s_51
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_52
        sll $0, 16, $0
        lda $0, piece 2 of s_52
        sll $0, 16, $0
        lda $0, piece 1 of s_52
        sll $0, 16, $0
        lda $0, piece 0 of s_52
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
        beq $0, L256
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
L256:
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
        beq $0, L258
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
L258:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L260
        lda $0, piece 3 of s_54
        sll $0, 16, $0
        lda $0, piece 2 of s_54
        sll $0, 16, $0
        lda $0, piece 1 of s_54
        sll $0, 16, $0
        lda $0, piece 0 of s_54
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
L260:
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
L262:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L263
        lda $0, 0($31)
        stq $0, -32($15)
        lda $0, 5($31)
        stq $0, -40($15)
L264:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L266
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
L265:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -32($15)
        br L264
L266:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 40($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L262
L263:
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
        lda $0, piece 3 of s_55
        sll $0, 16, $0
        lda $0, piece 2 of s_55
        sll $0, 16, $0
        lda $0, piece 1 of s_55
        sll $0, 16, $0
        lda $0, piece 0 of s_55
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
        beq $0, L267
        lda $0, piece 3 of s_56
        sll $0, 16, $0
        lda $0, piece 2 of s_56
        sll $0, 16, $0
        lda $0, piece 1 of s_56
        sll $0, 16, $0
        lda $0, piece 0 of s_56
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
L267:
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
        lda $0, piece 3 of s_57
        sll $0, 16, $0
        lda $0, piece 2 of s_57
        sll $0, 16, $0
        lda $0, piece 1 of s_57
        sll $0, 16, $0
        lda $0, piece 0 of s_57
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        bsr $26, f_tm_list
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
        lda $0, piece 3 of s_60
        sll $0, 16, $0
        lda $0, piece 2 of s_60
        sll $0, 16, $0
        lda $0, piece 1 of s_60
        sll $0, 16, $0
        lda $0, piece 0 of s_60
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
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
        beq $0, L269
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
        br L270
L269:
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
L270:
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
        lda $0, 7($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_tm_end_call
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
        bsr $26, f_say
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
        lda $0, piece 3 of s_68
        sll $0, 16, $0
        lda $0, piece 2 of s_68
        sll $0, 16, $0
        lda $0, piece 1 of s_68
        sll $0, 16, $0
        lda $0, piece 0 of s_68
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_tm_check
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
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
L271:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L273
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
L272:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L271
L273:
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
        lda $0, piece 3 of s_71
        sll $0, 16, $0
        lda $0, piece 2 of s_71
        sll $0, 16, $0
        lda $0, piece 1 of s_71
        sll $0, 16, $0
        lda $0, piece 0 of s_71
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
L274:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L276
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
        beq $0, L279
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_72
        sll $0, 16, $0
        lda $0, piece 2 of s_72
        sll $0, 16, $0
        lda $0, piece 1 of s_72
        sll $0, 16, $0
        lda $0, piece 0 of s_72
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
L279:
        beq $0, L277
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
        lda $0, piece 3 of s_73
        sll $0, 16, $0
        lda $0, piece 2 of s_73
        sll $0, 16, $0
        lda $0, piece 1 of s_73
        sll $0, 16, $0
        lda $0, piece 0 of s_73
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_run
        lda $30, 16($30)
L277:
L275:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L274
L276:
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
L280:
        bsr $26, f___getc
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L282
        br L280
L282:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 13($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L284
        br L281
L284:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L288
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 127($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L288:
        beq $0, L286
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
        beq $0, L289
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
L289:
        br L280
L286:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L293
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 78($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L293:
        beq $0, L291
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
L291:
        br L280
L281:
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
L294:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L296
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L296:
        beq $0, L295
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L294
L295:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L297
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
L299:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L300
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L299
L300:
L297:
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
        beq $0, L301
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L301:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_74
        sll $0, 16, $0
        lda $0, piece 2 of s_74
        sll $0, 16, $0
        lda $0, piece 1 of s_74
        sll $0, 16, $0
        lda $0, piece 0 of s_74
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L303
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
        lda $0, piece 3 of s_78
        sll $0, 16, $0
        lda $0, piece 2 of s_78
        sll $0, 16, $0
        lda $0, piece 1 of s_78
        sll $0, 16, $0
        lda $0, piece 0 of s_78
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
        lda $30, 8($30)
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
        lda $0, piece 3 of s_84
        sll $0, 16, $0
        lda $0, piece 2 of s_84
        sll $0, 16, $0
        lda $0, piece 1 of s_84
        sll $0, 16, $0
        lda $0, piece 0 of s_84
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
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
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L303:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_87
        sll $0, 16, $0
        lda $0, piece 2 of s_87
        sll $0, 16, $0
        lda $0, piece 1 of s_87
        sll $0, 16, $0
        lda $0, piece 0 of s_87
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L305
        bsr $26, f_listing
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L305:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_88
        sll $0, 16, $0
        lda $0, piece 2 of s_88
        sll $0, 16, $0
        lda $0, piece 1 of s_88
        sll $0, 16, $0
        lda $0, piece 0 of s_88
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L307
        bsr $26, f_selftest
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L307:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_89
        sll $0, 16, $0
        lda $0, piece 2 of s_89
        sll $0, 16, $0
        lda $0, piece 1 of s_89
        sll $0, 16, $0
        lda $0, piece 0 of s_89
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L309
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L309:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_90
        sll $0, 16, $0
        lda $0, piece 2 of s_90
        sll $0, 16, $0
        lda $0, piece 1 of s_90
        sll $0, 16, $0
        lda $0, piece 0 of s_90
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L311
        bsr $26, f_room
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L311:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_91
        sll $0, 16, $0
        lda $0, piece 2 of s_91
        sll $0, 16, $0
        lda $0, piece 1 of s_91
        sll $0, 16, $0
        lda $0, piece 0 of s_91
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L313
        bsr $26, f_load
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L313:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_92
        sll $0, 16, $0
        lda $0, piece 2 of s_92
        sll $0, 16, $0
        lda $0, piece 1 of s_92
        sll $0, 16, $0
        lda $0, piece 0 of s_92
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L315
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
L315:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_93
        sll $0, 16, $0
        lda $0, piece 2 of s_93
        sll $0, 16, $0
        lda $0, piece 1 of s_93
        sll $0, 16, $0
        lda $0, piece 0 of s_93
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L317
        bsr $26, f_tm_list
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L317:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_94
        sll $0, 16, $0
        lda $0, piece 2 of s_94
        sll $0, 16, $0
        lda $0, piece 1 of s_94
        sll $0, 16, $0
        lda $0, piece 0 of s_94
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L319
        bsr $26, f_tm_check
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
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L319:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_96
        sll $0, 16, $0
        lda $0, piece 2 of s_96
        sll $0, 16, $0
        lda $0, piece 1 of s_96
        sll $0, 16, $0
        lda $0, piece 0 of s_96
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L321
        bsr $26, f_trial
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L321:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_97
        sll $0, 16, $0
        lda $0, piece 2 of s_97
        sll $0, 16, $0
        lda $0, piece 1 of s_97
        sll $0, 16, $0
        lda $0, piece 0 of s_97
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        bne $0, L325
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_98
        sll $0, 16, $0
        lda $0, piece 2 of s_98
        sll $0, 16, $0
        lda $0, piece 1 of s_98
        sll $0, 16, $0
        lda $0, piece 0 of s_98
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
L325:
        beq $0, L323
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
        beq $0, L326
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
        br L327
L326:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_98
        sll $0, 16, $0
        lda $0, piece 2 of s_98
        sll $0, 16, $0
        lda $0, piece 1 of s_98
        sll $0, 16, $0
        lda $0, piece 0 of s_98
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L328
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
        ldq $0, -24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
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
        br L329
L328:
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
        beq $0, L330
        lda $0, piece 3 of s_102
        sll $0, 16, $0
        lda $0, piece 2 of s_102
        sll $0, 16, $0
        lda $0, piece 1 of s_102
        sll $0, 16, $0
        lda $0, piece 0 of s_102
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        br L331
L330:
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
L331:
L329:
L327:
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L323:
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
        lda $0, piece 3 of s_103
        sll $0, 16, $0
        lda $0, piece 2 of s_103
        sll $0, 16, $0
        lda $0, piece 1 of s_103
        sll $0, 16, $0
        lda $0, piece 0 of s_103
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L332
        ldq $0, -8($15)
        stq $0, -16($15)
L334:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L336
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L336:
        beq $0, L335
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L334
L335:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L337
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
L337:
L332:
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
        beq $0, L339
        lda $0, piece 3 of s_104
        sll $0, 16, $0
        lda $0, piece 2 of s_104
        sll $0, 16, $0
        lda $0, piece 1 of s_104
        sll $0, 16, $0
        lda $0, piece 0 of s_104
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
L339:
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
        lda $0, piece 3 of s_105
        sll $0, 16, $0
        lda $0, piece 2 of s_105
        sll $0, 16, $0
        lda $0, piece 1 of s_105
        sll $0, 16, $0
        lda $0, piece 0 of s_105
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_106
        sll $0, 16, $0
        lda $0, piece 2 of s_106
        sll $0, 16, $0
        lda $0, piece 1 of s_106
        sll $0, 16, $0
        lda $0, piece 0 of s_106
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_107
        sll $0, 16, $0
        lda $0, piece 2 of s_107
        sll $0, 16, $0
        lda $0, piece 1 of s_107
        sll $0, 16, $0
        lda $0, piece 0 of s_107
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_108
        sll $0, 16, $0
        lda $0, piece 2 of s_108
        sll $0, 16, $0
        lda $0, piece 1 of s_108
        sll $0, 16, $0
        lda $0, piece 0 of s_108
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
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
        lda $0, piece 3 of s_106
        sll $0, 16, $0
        lda $0, piece 2 of s_106
        sll $0, 16, $0
        lda $0, piece 1 of s_106
        sll $0, 16, $0
        lda $0, piece 0 of s_106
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
        lda $0, piece 3 of s_111
        sll $0, 16, $0
        lda $0, piece 2 of s_111
        sll $0, 16, $0
        lda $0, piece 1 of s_111
        sll $0, 16, $0
        lda $0, piece 0 of s_111
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_112
        sll $0, 16, $0
        lda $0, piece 2 of s_112
        sll $0, 16, $0
        lda $0, piece 1 of s_112
        sll $0, 16, $0
        lda $0, piece 0 of s_112
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_114
        sll $0, 16, $0
        lda $0, piece 2 of s_114
        sll $0, 16, $0
        lda $0, piece 1 of s_114
        sll $0, 16, $0
        lda $0, piece 0 of s_114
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
        lda $0, piece 3 of s_115
        sll $0, 16, $0
        lda $0, piece 2 of s_115
        sll $0, 16, $0
        lda $0, piece 1 of s_115
        sll $0, 16, $0
        lda $0, piece 0 of s_115
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_116
        sll $0, 16, $0
        lda $0, piece 2 of s_116
        sll $0, 16, $0
        lda $0, piece 1 of s_116
        sll $0, 16, $0
        lda $0, piece 0 of s_116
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
        lda $0, piece 3 of s_117
        sll $0, 16, $0
        lda $0, piece 2 of s_117
        sll $0, 16, $0
        lda $0, piece 1 of s_117
        sll $0, 16, $0
        lda $0, piece 0 of s_117
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_118
        sll $0, 16, $0
        lda $0, piece 2 of s_118
        sll $0, 16, $0
        lda $0, piece 1 of s_118
        sll $0, 16, $0
        lda $0, piece 0 of s_118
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
        lda $0, piece 3 of s_119
        sll $0, 16, $0
        lda $0, piece 2 of s_119
        sll $0, 16, $0
        lda $0, piece 1 of s_119
        sll $0, 16, $0
        lda $0, piece 0 of s_119
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_120
        sll $0, 16, $0
        lda $0, piece 2 of s_120
        sll $0, 16, $0
        lda $0, piece 1 of s_120
        sll $0, 16, $0
        lda $0, piece 0 of s_120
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
        lda $0, piece 3 of s_121
        sll $0, 16, $0
        lda $0, piece 2 of s_121
        sll $0, 16, $0
        lda $0, piece 1 of s_121
        sll $0, 16, $0
        lda $0, piece 0 of s_121
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_122
        sll $0, 16, $0
        lda $0, piece 2 of s_122
        sll $0, 16, $0
        lda $0, piece 1 of s_122
        sll $0, 16, $0
        lda $0, piece 0 of s_122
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
        lda $0, piece 3 of s_123
        sll $0, 16, $0
        lda $0, piece 2 of s_123
        sll $0, 16, $0
        lda $0, piece 1 of s_123
        sll $0, 16, $0
        lda $0, piece 0 of s_123
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_124
        sll $0, 16, $0
        lda $0, piece 2 of s_124
        sll $0, 16, $0
        lda $0, piece 1 of s_124
        sll $0, 16, $0
        lda $0, piece 0 of s_124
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
        lda $0, piece 3 of s_125
        sll $0, 16, $0
        lda $0, piece 2 of s_125
        sll $0, 16, $0
        lda $0, piece 1 of s_125
        sll $0, 16, $0
        lda $0, piece 0 of s_125
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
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
        lda $0, piece 3 of s_72
        sll $0, 16, $0
        lda $0, piece 2 of s_72
        sll $0, 16, $0
        lda $0, piece 1 of s_72
        sll $0, 16, $0
        lda $0, piece 0 of s_72
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_113
        sll $0, 16, $0
        lda $0, piece 2 of s_113
        sll $0, 16, $0
        lda $0, piece 1 of s_113
        sll $0, 16, $0
        lda $0, piece 0 of s_113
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
        lda $0, piece 3 of s_128
        sll $0, 16, $0
        lda $0, piece 2 of s_128
        sll $0, 16, $0
        lda $0, piece 1 of s_128
        sll $0, 16, $0
        lda $0, piece 0 of s_128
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
        lda $0, piece 3 of s_129
        sll $0, 16, $0
        lda $0, piece 2 of s_129
        sll $0, 16, $0
        lda $0, piece 1 of s_129
        sll $0, 16, $0
        lda $0, piece 0 of s_129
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
        lda $0, piece 3 of s_130
        sll $0, 16, $0
        lda $0, piece 2 of s_130
        sll $0, 16, $0
        lda $0, piece 1 of s_130
        sll $0, 16, $0
        lda $0, piece 0 of s_130
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        lda $0, piece 3 of s_131
        sll $0, 16, $0
        lda $0, piece 2 of s_131
        sll $0, 16, $0
        lda $0, piece 1 of s_131
        sll $0, 16, $0
        lda $0, piece 0 of s_131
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
        lda $0, piece 3 of s_132
        sll $0, 16, $0
        lda $0, piece 2 of s_132
        sll $0, 16, $0
        lda $0, piece 1 of s_132
        sll $0, 16, $0
        lda $0, piece 0 of s_132
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
        lda $30, 8($30)
        bsr $26, f_selftest
L341:
        lda $0, piece 3 of s_133
        sll $0, 16, $0
        lda $0, piece 2 of s_133
        sll $0, 16, $0
        lda $0, piece 1 of s_133
        sll $0, 16, $0
        lda $0, piece 0 of s_133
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
        beq $0, L343
        br L342
L343:
        br L341
L342:
        lda $0, piece 3 of s_134
        sll $0, 16, $0
        lda $0, piece 2 of s_134
        sll $0, 16, $0
        lda $0, piece 1 of s_134
        sll $0, 16, $0
        lda $0, piece 0 of s_134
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
