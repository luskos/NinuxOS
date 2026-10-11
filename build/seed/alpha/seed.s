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
f_puts:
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
        beq $0, L15
        lda $0, 45($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
        ldq $0, 16($15)
        negq $0, $0
        stq $0, 16($15)
L15:
        ldq $0, 16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 10($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L17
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
L17:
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
L19:
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L21
        ldq $0, 24($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, 16($15)
        ldbu $0, 0($0)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L21:
        beq $0, L20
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
        br L19
L20:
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
L22:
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
        beq $0, L23
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L22
L23:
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
L24:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L26
        lda $0, 32($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f___putc
        lda $30, 8($30)
L25:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L24
L26:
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
        beq $0, L27
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L27:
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
L29:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L31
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
        beq $0, L32
        ldq $0, -16($15)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L32:
L30:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L29
L31:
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
        beq $0, L34
        ldq $0, 24($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, piece 3 of s_1
        sll $0, 16, $0
        lda $0, piece 2 of s_1
        sll $0, 16, $0
        lda $0, piece 1 of s_1
        sll $0, 16, $0
        lda $0, piece 0 of s_1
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
L34:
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
        lda $0, piece 3 of s_2
        sll $0, 16, $0
        lda $0, piece 2 of s_2
        sll $0, 16, $0
        lda $0, piece 1 of s_2
        sll $0, 16, $0
        lda $0, piece 0 of s_2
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
        lda $0, piece 3 of s_3
        sll $0, 16, $0
        lda $0, piece 2 of s_3
        sll $0, 16, $0
        lda $0, piece 1 of s_3
        sll $0, 16, $0
        lda $0, piece 0 of s_3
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
        lda $0, piece 3 of s_4
        sll $0, 16, $0
        lda $0, piece 2 of s_4
        sll $0, 16, $0
        lda $0, piece 1 of s_4
        sll $0, 16, $0
        lda $0, piece 0 of s_4
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 2($31)
        stq $0, -8($15)
        lda $0, 100($31)
        stq $0, -32($15)
L36:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L38
        lda $0, 2($31)
        stq $0, -16($15)
        lda $0, 1($31)
        stq $0, -24($15)
L39:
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
        beq $0, L40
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
        beq $0, L41
        lda $0, 0($31)
        stq $0, -24($15)
        br L40
L41:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L39
L40:
        ldq $0, -24($15)
        beq $0, L43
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
L43:
L37:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L36
L38:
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
        lda $0, piece 3 of s_5
        sll $0, 16, $0
        lda $0, piece 2 of s_5
        sll $0, 16, $0
        lda $0, piece 1 of s_5
        sll $0, 16, $0
        lda $0, piece 0 of s_5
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
L45:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L47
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
L46:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L45
L47:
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
L48:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L50
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
L49:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L48
L50:
        lda $0, piece 3 of s_6
        sll $0, 16, $0
        lda $0, piece 2 of s_6
        sll $0, 16, $0
        lda $0, piece 1 of s_6
        sll $0, 16, $0
        lda $0, piece 0 of s_6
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
        beq $0, L51
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L51:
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
        lda $0, piece 3 of s_7
        sll $0, 16, $0
        lda $0, piece 2 of s_7
        sll $0, 16, $0
        lda $0, piece 1 of s_7
        sll $0, 16, $0
        lda $0, piece 0 of s_7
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
        lda $0, piece 3 of s_8
        sll $0, 16, $0
        lda $0, piece 2 of s_8
        sll $0, 16, $0
        lda $0, piece 1 of s_8
        sll $0, 16, $0
        lda $0, piece 0 of s_8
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
        beq $0, L53
        lda $0, piece 3 of s_9
        sll $0, 16, $0
        lda $0, piece 2 of s_9
        sll $0, 16, $0
        lda $0, piece 1 of s_9
        sll $0, 16, $0
        lda $0, piece 0 of s_9
        stq $0, 16($15)
L53:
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
        beq $0, L55
        lda $0, 31($31)
        stq $0, -8($15)
L55:
        lda $0, 0($31)
        stq $0, -16($15)
        ldq $0, -8($15)
        stq $0, -40($15)
L57:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L59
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
L58:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L57
L59:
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
L60:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -48($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L62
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
L63:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L65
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
        beq $0, L66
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
L66:
L64:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L63
L65:
L61:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -16($15)
        br L60
L62:
        lda $0, piece 3 of s_10
        sll $0, 16, $0
        lda $0, piece 2 of s_10
        sll $0, 16, $0
        lda $0, piece 1 of s_10
        sll $0, 16, $0
        lda $0, piece 0 of s_10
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
        lda $0, piece 3 of s_11
        sll $0, 16, $0
        lda $0, piece 2 of s_11
        sll $0, 16, $0
        lda $0, piece 1 of s_11
        sll $0, 16, $0
        lda $0, piece 0 of s_11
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
        lda $0, piece 3 of s_12
        sll $0, 16, $0
        lda $0, piece 2 of s_12
        sll $0, 16, $0
        lda $0, piece 1 of s_12
        sll $0, 16, $0
        lda $0, piece 0 of s_12
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        lda $0, 64($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_13
        sll $0, 16, $0
        lda $0, piece 2 of s_13
        sll $0, 16, $0
        lda $0, piece 1 of s_13
        sll $0, 16, $0
        lda $0, piece 0 of s_13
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
        lda $0, piece 3 of s_14
        sll $0, 16, $0
        lda $0, piece 2 of s_14
        sll $0, 16, $0
        lda $0, piece 1 of s_14
        sll $0, 16, $0
        lda $0, piece 0 of s_14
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
        lda $0, piece 3 of s_15
        sll $0, 16, $0
        lda $0, piece 2 of s_15
        sll $0, 16, $0
        lda $0, piece 1 of s_15
        sll $0, 16, $0
        lda $0, piece 0 of s_15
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
        lda $0, piece 3 of s_16
        sll $0, 16, $0
        lda $0, piece 2 of s_16
        sll $0, 16, $0
        lda $0, piece 1 of s_16
        sll $0, 16, $0
        lda $0, piece 0 of s_16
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
        lda $0, piece 3 of s_17
        sll $0, 16, $0
        lda $0, piece 2 of s_17
        sll $0, 16, $0
        lda $0, piece 1 of s_17
        sll $0, 16, $0
        lda $0, piece 0 of s_17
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
        lda $0, piece 3 of s_18
        sll $0, 16, $0
        lda $0, piece 2 of s_18
        sll $0, 16, $0
        lda $0, piece 1 of s_18
        sll $0, 16, $0
        lda $0, piece 0 of s_18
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
        lda $0, piece 3 of s_19
        sll $0, 16, $0
        lda $0, piece 2 of s_19
        sll $0, 16, $0
        lda $0, piece 1 of s_19
        sll $0, 16, $0
        lda $0, piece 0 of s_19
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
        lda $0, piece 3 of s_3
        sll $0, 16, $0
        lda $0, piece 2 of s_3
        sll $0, 16, $0
        lda $0, piece 1 of s_3
        sll $0, 16, $0
        lda $0, piece 0 of s_3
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
f_free_place:
        lda $30, -16($30)
        mov $26, $2
        stq $2, 8($30)
        stq $15, 0($30)
        mov $30, $15
        lda $0, piece 3 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 2 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 1 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 0 of b_SLOTS
        lda $30, -8($30)
        stq $0, 0($30)
        lda $2, piece 3 of g_USED
        sll $2, 16, $2
        lda $2, piece 2 of g_USED
        sll $2, 16, $2
        lda $2, piece 1 of g_USED
        sll $2, 16, $2
        lda $2, piece 0 of g_USED
        ldq $0, 0($2)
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
        lda $0, 4($31)
        sll $0, 16, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 256($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L68
        lda $0, piece 3 of s_20
        sll $0, 16, $0
        lda $0, piece 2 of s_20
        sll $0, 16, $0
        lda $0, piece 1 of s_20
        sll $0, 16, $0
        lda $0, piece 0 of s_20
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
L68:
        lda $0, piece 3 of s_21
        sll $0, 16, $0
        lda $0, piece 2 of s_21
        sll $0, 16, $0
        lda $0, piece 1 of s_21
        sll $0, 16, $0
        lda $0, piece 0 of s_21
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
        lda $30, 8($30)
        bsr $26, f_free_place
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
        bsr $26, f_puts
        lda $30, 8($30)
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
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_free_place
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_23
        sll $0, 16, $0
        lda $0, piece 2 of s_23
        sll $0, 16, $0
        lda $0, piece 1 of s_23
        sll $0, 16, $0
        lda $0, piece 0 of s_23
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
L70:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 2($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L71
        bsr $26, f___getc
        stq $0, -24($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L72
        br L70
L72:
        lda $0, -1($31)
        stq $0, -32($15)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L76
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 57($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L76:
        beq $0, L74
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 48($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L75
L74:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 97($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L79
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 102($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L79:
        beq $0, L77
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 87($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L78
L77:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 65($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L82
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 70($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
L82:
        beq $0, L80
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 55($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        stq $0, -32($15)
        br L81
L80:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 46($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L83
        lda $0, -1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L83:
L81:
L78:
L75:
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L85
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
L85:
        br L70
L71:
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
        lda $30, -56($30)
        lda $0, 4($31)
        sll $0, 16, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 256($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L87
        bsr $26, f_room
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L87:
        bsr $26, f_free_place
        stq $0, -8($15)
        lda $0, 72($31)
        stq $0, -16($15)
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
        stq $0, -24($15)
L89:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L90
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L91
        lda $0, piece 3 of s_25
        sll $0, 16, $0
        lda $0, piece 2 of s_25
        sll $0, 16, $0
        lda $0, piece 1 of s_25
        sll $0, 16, $0
        lda $0, piece 0 of s_25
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
L91:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L89
L90:
        ldq $0, -8($15)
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
        stq $0, -32($15)
        ldq $0, -8($15)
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
        stq $0, -40($15)
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 79($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L93
        ldq $0, -8($15)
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
        beq $0, L93
        ldq $0, -8($15)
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
        beq $0, L93
        ldq $0, -8($15)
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
        beq $0, L93
        ldq $0, -8($15)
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
L93:
        stq $0, -48($15)
        ldq $0, -48($15)
        beq $0, L94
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
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L94
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -16($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L94
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L94
        ldq $0, -40($15)
        lda $30, -8($30)
        stq $0, 0($30)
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
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -8($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $1, $0, $0
        beq $0, L94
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
L94:
        stq $0, -48($15)
L95:
        bsr $26, f_hexin
        stq $0, -56($15)
        ldq $0, -56($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L97
        br L96
L97:
        ldq $0, -48($15)
        beq $0, L101
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L101:
        beq $0, L99
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -56($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
L99:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L95
L96:
        ldq $0, -48($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L104
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -32($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L104:
        beq $0, L102
        lda $0, piece 3 of s_26
        sll $0, 16, $0
        lda $0, piece 2 of s_26
        sll $0, 16, $0
        lda $0, piece 1 of s_26
        sll $0, 16, $0
        lda $0, piece 0 of s_26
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
L102:
L105:
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L106
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        stb $0, 0($1)
        ldq $0, -24($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -24($15)
        br L105
L106:
        ldq $0, -8($15)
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
        ldq $0, -8($15)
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
        ldq $0, -8($15)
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
        ldq $0, -8($15)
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
        ldq $0, -8($15)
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
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -40($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 2 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 1 of b_SLOTS
        sll $0, 16, $0
        lda $0, piece 0 of b_SLOTS
        ldq $1, 0($30)
        lda $30, 8($30)
        subq $1, $0, $0
        lda $2, piece 3 of g_USED
        sll $2, 16, $2
        lda $2, piece 2 of g_USED
        sll $2, 16, $2
        lda $2, piece 1 of g_USED
        sll $2, 16, $2
        lda $2, piece 0 of g_USED
        stq $0, 0($2)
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
        ldq $0, -8($15)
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
        ldq $0, -32($15)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_putn
        lda $30, 8($30)
        lda $0, piece 3 of s_29
        sll $0, 16, $0
        lda $0, piece 2 of s_29
        sll $0, 16, $0
        lda $0, piece 1 of s_29
        sll $0, 16, $0
        lda $0, piece 0 of s_29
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
L107:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L109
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
        lda $0, piece 3 of s_30
        sll $0, 16, $0
        lda $0, piece 2 of s_30
        sll $0, 16, $0
        lda $0, piece 1 of s_30
        sll $0, 16, $0
        lda $0, piece 0 of s_30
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
L108:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L107
L109:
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
        lda $0, piece 3 of s_31
        sll $0, 16, $0
        lda $0, piece 2 of s_31
        sll $0, 16, $0
        lda $0, piece 1 of s_31
        sll $0, 16, $0
        lda $0, piece 0 of s_31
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
L110:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        ldq $0, -24($15)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L112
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
        beq $0, L115
        ldq $0, -16($15)
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_32
        sll $0, 16, $0
        lda $0, piece 2 of s_32
        sll $0, 16, $0
        lda $0, piece 1 of s_32
        sll $0, 16, $0
        lda $0, piece 0 of s_32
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
L115:
        beq $0, L113
        lda $0, piece 3 of s_30
        sll $0, 16, $0
        lda $0, piece 2 of s_30
        sll $0, 16, $0
        lda $0, piece 1 of s_30
        sll $0, 16, $0
        lda $0, piece 0 of s_30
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
        lda $0, piece 3 of s_33
        sll $0, 16, $0
        lda $0, piece 2 of s_33
        sll $0, 16, $0
        lda $0, piece 1 of s_33
        sll $0, 16, $0
        lda $0, piece 0 of s_33
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_run
        lda $30, 16($30)
L113:
L111:
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L110
L112:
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
L116:
        bsr $26, f___getc
        stq $0, -16($15)
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
        beq $0, L118
        br L116
L118:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 13($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L120
        br L117
L120:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 8($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        bne $0, L124
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 127($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
L124:
        beq $0, L122
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $0, $1, $0
        beq $0, L125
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
L125:
        br L116
L122:
        ldq $0, -16($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmple $0, $1, $0
        beq $0, L129
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 78($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmplt $1, $0, $0
L129:
        beq $0, L127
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
L127:
        br L116
L117:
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
L130:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L132
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L132:
        beq $0, L131
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L130
L131:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L133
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
L135:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L136
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L135
L136:
L133:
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
        beq $0, L137
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L137:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_34
        sll $0, 16, $0
        lda $0, piece 2 of s_34
        sll $0, 16, $0
        lda $0, piece 1 of s_34
        sll $0, 16, $0
        lda $0, piece 0 of s_34
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L139
        lda $0, piece 3 of s_35
        sll $0, 16, $0
        lda $0, piece 2 of s_35
        sll $0, 16, $0
        lda $0, piece 1 of s_35
        sll $0, 16, $0
        lda $0, piece 0 of s_35
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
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
        bsr $26, f_say
        lda $30, 8($30)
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
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L139:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_43
        sll $0, 16, $0
        lda $0, piece 2 of s_43
        sll $0, 16, $0
        lda $0, piece 1 of s_43
        sll $0, 16, $0
        lda $0, piece 0 of s_43
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L141
        bsr $26, f_listing
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L141:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_44
        sll $0, 16, $0
        lda $0, piece 2 of s_44
        sll $0, 16, $0
        lda $0, piece 1 of s_44
        sll $0, 16, $0
        lda $0, piece 0 of s_44
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L143
        bsr $26, f_selftest
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L143:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_45
        sll $0, 16, $0
        lda $0, piece 2 of s_45
        sll $0, 16, $0
        lda $0, piece 1 of s_45
        sll $0, 16, $0
        lda $0, piece 0 of s_45
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L145
        lda $0, 0($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L145:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_46
        sll $0, 16, $0
        lda $0, piece 2 of s_46
        sll $0, 16, $0
        lda $0, piece 1 of s_46
        sll $0, 16, $0
        lda $0, piece 0 of s_46
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L147
        bsr $26, f_room
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L147:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_47
        sll $0, 16, $0
        lda $0, piece 2 of s_47
        sll $0, 16, $0
        lda $0, piece 1 of s_47
        sll $0, 16, $0
        lda $0, piece 0 of s_47
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L149
        bsr $26, f_load
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L149:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_48
        sll $0, 16, $0
        lda $0, piece 2 of s_48
        sll $0, 16, $0
        lda $0, piece 1 of s_48
        sll $0, 16, $0
        lda $0, piece 0 of s_48
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        bne $0, L153
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_49
        sll $0, 16, $0
        lda $0, piece 2 of s_49
        sll $0, 16, $0
        lda $0, piece 1 of s_49
        sll $0, 16, $0
        lda $0, piece 0 of s_49
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
L153:
        beq $0, L151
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
        beq $0, L154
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
        br L155
L154:
        lda $0, piece 3 of b_LINE
        sll $0, 16, $0
        lda $0, piece 2 of b_LINE
        sll $0, 16, $0
        lda $0, piece 1 of b_LINE
        sll $0, 16, $0
        lda $0, piece 0 of b_LINE
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_49
        sll $0, 16, $0
        lda $0, piece 2 of s_49
        sll $0, 16, $0
        lda $0, piece 1 of s_49
        sll $0, 16, $0
        lda $0, piece 0 of s_49
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L156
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
        ldq $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_puts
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
        lda $0, piece 3 of s_53
        sll $0, 16, $0
        lda $0, piece 2 of s_53
        sll $0, 16, $0
        lda $0, piece 1 of s_53
        sll $0, 16, $0
        lda $0, piece 0 of s_53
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
        br L157
L156:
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
        beq $0, L158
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
        br L159
L158:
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
L159:
L157:
L155:
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L151:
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
        lda $0, piece 3 of s_55
        sll $0, 16, $0
        lda $0, piece 2 of s_55
        sll $0, 16, $0
        lda $0, piece 1 of s_55
        sll $0, 16, $0
        lda $0, piece 0 of s_55
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_same
        lda $30, 16($30)
        beq $0, L160
        ldq $0, -8($15)
        stq $0, -16($15)
L162:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
        beq $0, L164
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        xor $0, 1, $0
L164:
        beq $0, L163
        ldq $0, -8($15)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 1($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        addq $1, $0, $0
        stq $0, -8($15)
        br L162
L163:
        ldq $0, -8($15)
        ldbu $0, 0($0)
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 32($31)
        ldq $1, 0($30)
        lda $30, 8($30)
        cmpeq $1, $0, $0
        beq $0, L165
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
L165:
L160:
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
        beq $0, L167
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
        lda $0, 1($31)
        mov $15, $30
        ldq $15, 0($30)
        ldq $2, 8($30)
        mov $2, $26
        lda $30, 16($30)
        ret $31, ($26)
L167:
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
        lda $0, piece 3 of s_57
        sll $0, 16, $0
        lda $0, piece 2 of s_57
        sll $0, 16, $0
        lda $0, piece 1 of s_57
        sll $0, 16, $0
        lda $0, piece 0 of s_57
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_58
        sll $0, 16, $0
        lda $0, piece 2 of s_58
        sll $0, 16, $0
        lda $0, piece 1 of s_58
        sll $0, 16, $0
        lda $0, piece 0 of s_58
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_59
        sll $0, 16, $0
        lda $0, piece 2 of s_59
        sll $0, 16, $0
        lda $0, piece 1 of s_59
        sll $0, 16, $0
        lda $0, piece 0 of s_59
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_60
        sll $0, 16, $0
        lda $0, piece 2 of s_60
        sll $0, 16, $0
        lda $0, piece 1 of s_60
        sll $0, 16, $0
        lda $0, piece 0 of s_60
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_61
        sll $0, 16, $0
        lda $0, piece 2 of s_61
        sll $0, 16, $0
        lda $0, piece 1 of s_61
        sll $0, 16, $0
        lda $0, piece 0 of s_61
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_58
        sll $0, 16, $0
        lda $0, piece 2 of s_58
        sll $0, 16, $0
        lda $0, piece 1 of s_58
        sll $0, 16, $0
        lda $0, piece 0 of s_58
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_62
        sll $0, 16, $0
        lda $0, piece 2 of s_62
        sll $0, 16, $0
        lda $0, piece 1 of s_62
        sll $0, 16, $0
        lda $0, piece 0 of s_62
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_63
        sll $0, 16, $0
        lda $0, piece 2 of s_63
        sll $0, 16, $0
        lda $0, piece 1 of s_63
        sll $0, 16, $0
        lda $0, piece 0 of s_63
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, 0($31)
        lda $30, -8($30)
        stq $0, 0($30)
        bsr $26, f_put
        lda $30, 40($30)
        lda $0, piece 3 of s_64
        sll $0, 16, $0
        lda $0, piece 2 of s_64
        sll $0, 16, $0
        lda $0, piece 1 of s_64
        sll $0, 16, $0
        lda $0, piece 0 of s_64
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_66
        sll $0, 16, $0
        lda $0, piece 2 of s_66
        sll $0, 16, $0
        lda $0, piece 1 of s_66
        sll $0, 16, $0
        lda $0, piece 0 of s_66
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
        lda $0, piece 3 of s_67
        sll $0, 16, $0
        lda $0, piece 2 of s_67
        sll $0, 16, $0
        lda $0, piece 1 of s_67
        sll $0, 16, $0
        lda $0, piece 0 of s_67
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_68
        sll $0, 16, $0
        lda $0, piece 2 of s_68
        sll $0, 16, $0
        lda $0, piece 1 of s_68
        sll $0, 16, $0
        lda $0, piece 0 of s_68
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
        lda $0, piece 3 of s_69
        sll $0, 16, $0
        lda $0, piece 2 of s_69
        sll $0, 16, $0
        lda $0, piece 1 of s_69
        sll $0, 16, $0
        lda $0, piece 0 of s_69
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_70
        sll $0, 16, $0
        lda $0, piece 2 of s_70
        sll $0, 16, $0
        lda $0, piece 1 of s_70
        sll $0, 16, $0
        lda $0, piece 0 of s_70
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
        lda $0, piece 3 of s_71
        sll $0, 16, $0
        lda $0, piece 2 of s_71
        sll $0, 16, $0
        lda $0, piece 1 of s_71
        sll $0, 16, $0
        lda $0, piece 0 of s_71
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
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
        lda $0, piece 3 of s_73
        sll $0, 16, $0
        lda $0, piece 2 of s_73
        sll $0, 16, $0
        lda $0, piece 1 of s_73
        sll $0, 16, $0
        lda $0, piece 0 of s_73
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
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
        lda $0, piece 3 of s_75
        sll $0, 16, $0
        lda $0, piece 2 of s_75
        sll $0, 16, $0
        lda $0, piece 1 of s_75
        sll $0, 16, $0
        lda $0, piece 0 of s_75
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_76
        sll $0, 16, $0
        lda $0, piece 2 of s_76
        sll $0, 16, $0
        lda $0, piece 1 of s_76
        sll $0, 16, $0
        lda $0, piece 0 of s_76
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
        lda $0, piece 3 of s_77
        sll $0, 16, $0
        lda $0, piece 2 of s_77
        sll $0, 16, $0
        lda $0, piece 1 of s_77
        sll $0, 16, $0
        lda $0, piece 0 of s_77
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_78
        sll $0, 16, $0
        lda $0, piece 2 of s_78
        sll $0, 16, $0
        lda $0, piece 1 of s_78
        sll $0, 16, $0
        lda $0, piece 0 of s_78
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
        lda $0, piece 3 of s_32
        sll $0, 16, $0
        lda $0, piece 2 of s_32
        sll $0, 16, $0
        lda $0, piece 1 of s_32
        sll $0, 16, $0
        lda $0, piece 0 of s_32
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_65
        sll $0, 16, $0
        lda $0, piece 2 of s_65
        sll $0, 16, $0
        lda $0, piece 1 of s_65
        sll $0, 16, $0
        lda $0, piece 0 of s_65
        lda $30, -8($30)
        stq $0, 0($30)
        lda $0, piece 3 of s_79
        sll $0, 16, $0
        lda $0, piece 2 of s_79
        sll $0, 16, $0
        lda $0, piece 1 of s_79
        sll $0, 16, $0
        lda $0, piece 0 of s_79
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
        lda $0, piece 3 of s_80
        sll $0, 16, $0
        lda $0, piece 2 of s_80
        sll $0, 16, $0
        lda $0, piece 1 of s_80
        sll $0, 16, $0
        lda $0, piece 0 of s_80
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
        bsr $26, f_selftest
L169:
        lda $0, piece 3 of s_83
        sll $0, 16, $0
        lda $0, piece 2 of s_83
        sll $0, 16, $0
        lda $0, piece 1 of s_83
        sll $0, 16, $0
        lda $0, piece 0 of s_83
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
        beq $0, L171
        br L170
L171:
        br L169
L170:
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
