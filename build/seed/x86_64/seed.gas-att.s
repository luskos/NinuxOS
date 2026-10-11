# Seed.asmo for x86-64
# written by py2asm for many machines (pyton/py2many.py) for GNU as, AT&T syntax; to be linked with -Ttext=0x100000 and written out as a flat binary

.code64
.text
.globl boot

mb_header:
        .long 0x1BADB002, 0x10000, 0xE4514FFE, mb_header, mb_header, load_end, bss_end, boot
boot:
        # to long mode: page tables for the first gigabyte, then 64 bits
        .byte 250, 191, 0, 0, 1, 0, 49, 192, 185, 0, 12, 0, 0, 243, 171, 199
        .byte 5, 0, 0, 1, 0, 3, 16, 1, 0, 199, 5, 0, 16, 1, 0, 3
        .byte 32, 1, 0, 191, 0, 32, 1, 0, 184, 131, 0, 0, 0, 185, 0, 2
        .byte 0, 0, 137, 7, 199, 71, 4, 0, 0, 0, 0, 5, 0, 0, 32, 0
        .byte 131, 199, 8, 226, 237, 184, 0, 0, 1, 0, 15, 34, 216, 15, 32, 224
        .byte 131, 200, 32, 15, 34, 224, 185, 128, 0, 0, 192, 15, 50, 13, 0, 1
        .byte 0, 0, 15, 48, 15, 32, 192, 13, 1, 0, 0, 128, 15, 34, 192, 15
        .byte 1, 21, 184, 0, 16, 0, 234, 190, 0, 16, 0, 8, 0, 144, 144, 144
        .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 154, 32, 0
        .byte 0, 0, 0, 0, 0, 146, 0, 0, 23, 0, 160, 0, 16, 0, 49, 192
        .byte 142, 216, 142, 192, 142, 208, 144, 144, 144, 144, 144, 144, 144, 144, 144, 144
        movabsq $boot_stack_top, %rsp
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        movq %rax, %rcx
rt_putc_wait:
        movl $0x3FD, %edx
        inb %dx, %al
        testb $32, %al
        jz rt_putc_wait
        movq %rcx, %rax
        movl $0x3F8, %edx
        outb %al, %dx
        ret
rt_getc:
        movl $0x3FD, %edx
        inb %dx, %al
        testb $1, %al
        jz rt_getc_none
        movl $0x3F8, %edx
        inb %dx, %al
        movzbq %al, %rax
        ret
rt_getc_none:
        movq $-1, %rax
        ret
f___start:
        pushq %rbp
        movq %rsp, %rbp
        call f_main
        jmp halted
f_puts:
        pushq %rbp
        movq %rsp, %rbp
L1:
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L2
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        call rt_putc
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 16(%rbp)
        jmp L1
L2:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_nl:
        pushq %rbp
        movq %rsp, %rbp
        movq $13, %rax
        call rt_putc
        movq $10, %rax
        call rt_putc
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_say:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_nl
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_putn:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L3
        movq $45, %rax
        call rt_putc
        movq 16(%rbp), %rax
        negq %rax
        movq %rax, 16(%rbp)
L3:
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L5
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        pushq %rax
        call f_putn
        addq $8, %rsp
L5:
        movq $48, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        movq %rdx, %rax
        popq %rbx
        addq %rbx, %rax
        call rt_putc
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_same:
        pushq %rbp
        movq %rsp, %rbp
L7:
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L9
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L9:
        testq %rax, %rax
        jz L8
        movq 24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 24(%rbp)
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 16(%rbp)
        jmp L7
L8:
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_length:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
L10:
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L11
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L10
L11:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_pad:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        call f_length
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq 16(%rbp), %rax
        movq %rax, -16(%rbp)
L12:
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L14
        movq $32, %rax
        call rt_putc
L13:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L12
L14:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_put:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L15
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L15:
        movabsq $b_CAB, %rax
        pushq %rax
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq 48(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 32(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 24(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movabsq $g_COUNT, %rbx
        movq %rax, (%rbx)
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_find:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L17:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L19
        movabsq $b_CAB, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L20
        movq -16(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L20:
L18:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L17
L19:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_run:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L22
        movq 24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_1, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L22:
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        call *%rax
        addq $8, %rsp
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_hello:
        pushq %rbp
        movq %rsp, %rbp
        movabsq $s_2, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_0, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_3, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_primes:
        pushq %rbp
        movq %rsp, %rbp
        subq $32, %rsp
        movabsq $s_4, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $2, %rax
        movq %rax, -8(%rbp)
        movq $100, %rax
        movq %rax, -32(%rbp)
L24:
        movq -8(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L26
        movq $2, %rax
        movq %rax, -16(%rbp)
        movq $1, %rax
        movq %rax, -24(%rbp)
L27:
        movq -16(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L28
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        movq %rdx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L29
        movq $0, %rax
        movq %rax, -24(%rbp)
        jmp L28
L29:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L27
L28:
        movq -24(%rbp), %rax
        testq %rax, %rax
        jz L31
        movq $32, %rax
        call rt_putc
        movq -8(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
L31:
L25:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L24
L26:
        call f_nl
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_fib:
        pushq %rbp
        movq %rsp, %rbp
        subq $40, %rsp
        movabsq $s_5, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq $1, %rax
        movq %rax, -16(%rbp)
        movq $0, %rax
        movq %rax, -24(%rbp)
        movq $23, %rax
        movq %rax, -40(%rbp)
L33:
        movq -24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L35
        movq $32, %rax
        call rt_putc
        movq -16(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        movq -16(%rbp), %rax
        movq %rax, -8(%rbp)
        movq -32(%rbp), %rax
        movq %rax, -16(%rbp)
L34:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L33
L35:
        call f_nl
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_total:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq $1, %rax
        movq %rax, -16(%rbp)
        movq $101, %rax
        movq %rax, -24(%rbp)
L36:
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L38
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L37:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L36
L38:
        movabsq $s_6, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        call f_nl
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_move:
        pushq %rbp
        movq %rsp, %rbp
        movq 40(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L39
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L39:
        movq 40(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq 32(%rbp), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        call f_move
        addq $32, %rsp
        movabsq $g_MOVES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movabsq $g_MOVES, %rbx
        movq %rax, (%rbx)
        movq 40(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        movq 32(%rbp), %rax
        pushq %rax
        call f_move
        addq $32, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_hanoi:
        pushq %rbp
        movq %rsp, %rbp
        movq $0, %rax
        movabsq $g_MOVES, %rbx
        movq %rax, (%rbx)
        movq $10, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        call f_move
        addq $32, %rsp
        movabsq $s_7, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_MOVES, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_8, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_sort:
        pushq %rbp
        movq %rsp, %rbp
        subq $56, %rsp
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L41
        movabsq $s_9, %rax
        movq %rax, 16(%rbp)
L41:
        movq 16(%rbp), %rax
        pushq %rax
        call f_length
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $31, %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L43
        movq $31, %rax
        movq %rax, -8(%rbp)
L43:
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -40(%rbp)
L45:
        movq -16(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L47
        movabsq $b_WORK, %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        popq %rbx
        movb %al, (%rbx)
L46:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L45
L47:
        movabsq $b_WORK, %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -48(%rbp)
L48:
        movq -16(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L50
        movq $0, %rax
        movq %rax, -24(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -56(%rbp)
L51:
        movq -24(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L53
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L54
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        movq %rax, -32(%rbp)
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        popq %rbx
        movb %al, (%rbx)
        movabsq $b_WORK, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
L54:
L52:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L51
L53:
L49:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L48
L50:
        movabsq $s_10, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $b_WORK, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_11, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_bits:
        pushq %rbp
        movq %rsp, %rbp
        subq $32, %rsp
        movq $7, %rax
        movq %rax, -8(%rbp)
        movq $-6, %rax
        movq %rax, -16(%rbp)
        movq $12, %rax
        movq %rax, -24(%rbp)
        movq $0x7530, %rax
        movq %rax, -32(%rbp)
        movabsq $s_12, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $64, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_13, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_14, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $1, %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        movq %rax, %rcx
        movq %rbx, %rax
        shlq %cl, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_15, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq $9, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        popq %rbx
        movq %rax, %rcx
        movq %rbx, %rax
        sarq %cl, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_16, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_17, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        movq %rdx, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_18, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        xorq %rbx, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_19, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        notq %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_3, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_echo:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_free_place:
        pushq %rbp
        movq %rsp, %rbp
        movabsq $b_SLOTS, %rax
        pushq %rax
        movabsq $g_USED, %rbx
        movq (%rbx), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $15, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $-16, %rax
        popq %rbx
        andq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_room:
        pushq %rbp
        movq %rsp, %rbp
        movq $0x40000, %rax
        pushq %rax
        movq $0x100, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L56
        movabsq $s_20, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L56:
        movabsq $s_21, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_free_place
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $b_SLOTS, %rax
        pushq %rax
        movq $0x40000, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        call f_free_place
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_23, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_hexin:
        pushq %rbp
        movq %rsp, %rbp
        subq $32, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq $0, %rax
        movq %rax, -16(%rbp)
L58:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L59
        call rt_getc
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L60
        jmp L58
L60:
        movq $-1, %rax
        movq %rax, -32(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $48, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L64
        movq -24(%rbp), %rax
        pushq %rax
        movq $57, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L64:
        testq %rax, %rax
        jz L62
        movq -24(%rbp), %rax
        pushq %rax
        movq $48, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L63
L62:
        movq -24(%rbp), %rax
        pushq %rax
        movq $97, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L67
        movq -24(%rbp), %rax
        pushq %rax
        movq $102, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L67:
        testq %rax, %rax
        jz L65
        movq -24(%rbp), %rax
        pushq %rax
        movq $87, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L66
L65:
        movq -24(%rbp), %rax
        pushq %rax
        movq $65, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L70
        movq -24(%rbp), %rax
        pushq %rax
        movq $70, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L70:
        testq %rax, %rax
        jz L68
        movq -24(%rbp), %rax
        pushq %rax
        movq $55, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L69
L68:
        movq -24(%rbp), %rax
        pushq %rax
        movq $46, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L71
        movq $-1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L71:
L69:
L66:
L63:
        movq -32(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L73
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
L73:
        jmp L58
L59:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_load:
        pushq %rbp
        movq %rsp, %rbp
        subq $56, %rsp
        movq $0x40000, %rax
        pushq %rax
        movq $0x100, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L75
        call f_room
        movq %rbp, %rsp
        popq %rbp
        ret
L75:
        call f_free_place
        movq %rax, -8(%rbp)
        movq $72, %rax
        movq %rax, -16(%rbp)
        movabsq $s_24, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -24(%rbp)
L77:
        movq -24(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L78
        call f_hexin
        movq %rax, -56(%rbp)
        movq -56(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L79
        movabsq $s_25, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L79:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L77
L78:
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -32(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -40(%rbp)
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $79, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L81
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $77, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L81
        movq -8(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $83, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L81
        movq -8(%rbp), %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $65, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L81
        movq -8(%rbp), %rax
        pushq %rax
        movq $4, %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L81:
        movq %rax, -48(%rbp)
        movq -48(%rbp), %rax
        testq %rax, %rax
        jz L82
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L82
        movq -32(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L82
        movq -40(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L82
        movq -40(%rbp), %rax
        pushq %rax
        movabsq $b_SLOTS, %rax
        pushq %rax
        movq $0x40000, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L82
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L82:
        movq %rax, -48(%rbp)
L83:
        call f_hexin
        movq %rax, -56(%rbp)
        movq -56(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L85
        jmp L84
L85:
        movq -48(%rbp), %rax
        testq %rax, %rax
        jz L89
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L89:
        testq %rax, %rax
        jz L87
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
L87:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L83
L84:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L92
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L92:
        testq %rax, %rax
        jz L90
        movabsq $s_26, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L90:
L93:
        movq -24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L94
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L93
L94:
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $48, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $56, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movabsq $b_SLOTS, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movabsq $g_USED, %rbx
        movq %rax, (%rbx)
        movabsq $s_27, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_28, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_29, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_listing:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L95:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L97
        movabsq $b_CAB, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        movabsq $s_30, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $10, %rax
        pushq %rax
        call f_pad
        addq $16, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $6, %rax
        pushq %rax
        call f_pad
        addq $16, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L96:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L95
L97:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_selftest:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movabsq $s_31, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L98:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L100
        movabsq $b_CAB, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L103
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movabsq $s_32, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L103:
        testq %rax, %rax
        jz L101
        movabsq $s_30, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $8, %rax
        pushq %rax
        call f_pad
        addq $16, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movabsq $s_33, %rax
        pushq %rax
        call f_run
        addq $16, %rsp
L101:
L99:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L98
L100:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_readline:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
L104:
        call rt_getc
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L106
        jmp L104
L106:
        movq -16(%rbp), %rax
        pushq %rax
        movq $13, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L108
        jmp L105
L108:
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L112
        movq -16(%rbp), %rax
        pushq %rax
        movq $127, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L112:
        testq %rax, %rax
        jz L110
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L113
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -8(%rbp)
        movq $8, %rax
        call rt_putc
        movq $32, %rax
        call rt_putc
        movq $8, %rax
        call rt_putc
L113:
        jmp L104
L110:
        movq -16(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L117
        movq -8(%rbp), %rax
        pushq %rax
        movq $78, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L117:
        testq %rax, %rax
        jz L115
        movabsq $b_LINE, %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movq -16(%rbp), %rax
        call rt_putc
L115:
        jmp L104
L105:
        movabsq $b_LINE, %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        call f_nl
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_command:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movabsq $b_LINE, %rax
        movq %rax, -8(%rbp)
L118:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L120
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L120:
        testq %rax, %rax
        jz L119
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L118
L119:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L121
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L123:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L124
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L123
L124:
L121:
        movabsq $b_LINE, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L125
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L125:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_34, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L127
        movabsq $s_35, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_36, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_37, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_38, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_39, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_40, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_41, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_42, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L127:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_43, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L129
        call f_listing
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L129:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_44, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L131
        call f_selftest
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L131:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_45, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L133
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L133:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_46, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L135
        call f_room
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L135:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_47, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L137
        call f_load
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L137:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_48, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jnz L141
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_49, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
L141:
        testq %rax, %rax
        jz L139
        movq -8(%rbp), %rax
        pushq %rax
        call f_find
        addq $8, %rsp
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L142
        movabsq $s_50, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L143
L142:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_49, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L144
        movabsq $s_51, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_52, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_53, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L145
L144:
        movq -24(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L146
        movabsq $s_54, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L147
L146:
        movq -24(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L147:
L145:
L143:
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L139:
        movabsq $b_LINE, %rax
        movq %rax, -16(%rbp)
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_55, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L148
        movq -8(%rbp), %rax
        movq %rax, -16(%rbp)
L150:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L152
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L152:
        testq %rax, %rax
        jz L151
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L150
L151:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L153
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L153:
L148:
        movq -16(%rbp), %rax
        pushq %rax
        call f_find
        addq $8, %rsp
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L155
        movabsq $s_56, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L155:
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_run
        addq $16, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_main:
        pushq %rbp
        movq %rsp, %rbp
        movabsq $s_57, %rax
        pushq %rax
        movabsq $s_58, %rax
        pushq %rax
        movabsq $s_59, %rax
        pushq %rax
        movabsq $s_60, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_61, %rax
        pushq %rax
        movabsq $s_58, %rax
        pushq %rax
        movabsq $s_62, %rax
        pushq %rax
        movabsq $s_63, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_64, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_66, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hello, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_67, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_68, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_primes, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_69, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_70, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_fib, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_71, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_72, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_total, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_73, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_74, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hanoi, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_75, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_76, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_sort, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_77, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_78, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_bits, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_32, %rax
        pushq %rax
        movabsq $s_65, %rax
        pushq %rax
        movabsq $s_79, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_echo, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        call f_nl
        movabsq $s_80, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_0, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_81, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_82, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_selftest
L157:
        movabsq $s_83, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_readline
        call f_command
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L159
        jmp L158
L159:
        jmp L157
L158:
        movabsq $s_84, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp halted
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
s_0:
        .ascii "x86-64"
        .byte 0
s_1:
        .ascii ": an object with no socket (show it, or read its meta)."
        .byte 0
s_2:
        .ascii "Hello from an object of NinuxOS on "
        .byte 0
s_3:
        .ascii "."
        .byte 0
s_4:
        .ascii "Primes below 100:"
        .byte 0
s_5:
        .ascii "Fibonacci:"
        .byte 0
s_6:
        .ascii "1 + 2 + ... + 100 = "
        .byte 0
s_7:
        .ascii "Ten discs of Hanoi moved in "
        .byte 0
s_8:
        .ascii " moves."
        .byte 0
s_9:
        .ascii "functional objects"
        .byte 0
s_10:
        .ascii "Its letters in order: ["
        .byte 0
s_11:
        .ascii "]"
        .byte 0
s_12:
        .ascii "A word of this machine: "
        .byte 0
s_13:
        .ascii " bits. 7 * -6 = "
        .byte 0
s_14:
        .ascii ", 1 << 12 = "
        .byte 0
s_15:
        .ascii ", 30000 >> 3 = "
        .byte 0
s_16:
        .ascii ", 30000 // 7 = "
        .byte 0
s_17:
        .ascii ", 30000 % 7 = "
        .byte 0
s_18:
        .ascii ", 12 ^ 7 = "
        .byte 0
s_19:
        .ascii ", ~12 = "
        .byte 0
s_20:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."
        .byte 0
s_21:
        .ascii "An object that comes now is to lie at "
        .byte 0
s_22:
        .ascii "; "
        .byte 0
s_23:
        .ascii " bytes are free."
        .byte 0
s_24:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."
        .byte 0
s_25:
        .ascii "That was too short to be an object."
        .byte 0
s_26:
        .ascii "Not taken: not an object made for this machine and this place (ask `room`), or the cabinet is full."
        .byte 0
s_27:
        .ascii "Taken into the cabinet: "
        .byte 0
s_28:
        .ascii ", "
        .byte 0
s_29:
        .ascii " bytes."
        .byte 0
s_30:
        .ascii "  "
        .byte 0
s_31:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_32:
        .ascii "echo"
        .byte 0
s_33:
        .byte 0
s_34:
        .ascii "help"
        .byte 0
s_35:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_36:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_37:
        .ascii "meta NAME       its META"
        .byte 0
s_38:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_39:
        .ascii "selftest        every program called"
        .byte 0
s_40:
        .ascii "room            where an object that comes later is to lie"
        .byte 0
s_41:
        .ascii "load            an object taken from the serial line into the cabinet"
        .byte 0
s_42:
        .ascii "off             the machine stops"
        .byte 0
s_43:
        .ascii "list"
        .byte 0
s_44:
        .ascii "selftest"
        .byte 0
s_45:
        .ascii "off"
        .byte 0
s_46:
        .ascii "room"
        .byte 0
s_47:
        .ascii "load"
        .byte 0
s_48:
        .ascii "show"
        .byte 0
s_49:
        .ascii "meta"
        .byte 0
s_50:
        .ascii "No such object in the cabinet."
        .byte 0
s_51:
        .ascii "name:"
        .byte 0
s_52:
        .ascii "  type:"
        .byte 0
s_53:
        .ascii "  what:"
        .byte 0
s_54:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_55:
        .ascii "run"
        .byte 0
s_56:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_57:
        .ascii "readme"
        .byte 0
s_58:
        .ascii "text"
        .byte 0
s_59:
        .ascii "what this is"
        .byte 0
s_60:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_61:
        .ascii "rules"
        .byte 0
s_62:
        .ascii "the rules of the system"
        .byte 0
s_63:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_64:
        .ascii "hello"
        .byte 0
s_65:
        .ascii "app"
        .byte 0
s_66:
        .ascii "a greeting"
        .byte 0
s_67:
        .ascii "primes"
        .byte 0
s_68:
        .ascii "the primes below 100"
        .byte 0
s_69:
        .ascii "fib"
        .byte 0
s_70:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_71:
        .ascii "total"
        .byte 0
s_72:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_73:
        .ascii "hanoi"
        .byte 0
s_74:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_75:
        .ascii "sort"
        .byte 0
s_76:
        .ascii "the letters of a text put in order"
        .byte 0
s_77:
        .ascii "bits"
        .byte 0
s_78:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_79:
        .ascii "what was typed, said back"
        .byte 0
s_80:
        .ascii "NinuxOS seed 0.2 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_81:
        .ascii "Cabinet: "
        .byte 0
s_82:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_83:
        .ascii "ninux> "
        .byte 0
s_84:
        .ascii "The machine stops."
        .byte 0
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
boot_stack_top:
bss_end:
