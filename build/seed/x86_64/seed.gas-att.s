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
        movq $2, %rax
        movabsq $g_OWNER, %rbx
        movq %rax, (%rbx)
        call f_main
        jmp halted
f_tm_puts:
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
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_putn:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L3
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
L3:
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
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_nl:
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
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_head:
        pushq %rbp
        movq %rsp, %rbp
        movq $48, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_seal:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        xorq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        xorq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        xorq %rbx, %rax
        pushq %rax
        movq $0x5B4E, %rax
        popq %rbx
        xorq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_write:
        pushq %rbp
        movq %rsp, %rbp
        movq 48(%rbp), %rax
        pushq %rax
        movq $0x5B4E, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 32(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 24(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 48(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $0x5D4E, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 48(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_fill:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq 24(%rbp), %rax
        movq %rax, -16(%rbp)
L5:
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L7
        movq 32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
L6:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L5
L7:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_start:
        pushq %rbp
        movq %rsp, %rbp
        movq 24(%rbp), %rax
        pushq %rax
        movq $15, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $-16, %rax
        popq %rbx
        andq %rbx, %rax
        movabsq $g_TM_FROM, %rbx
        movq %rax, (%rbx)
        movq 16(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $-16, %rax
        popq %rbx
        andq %rbx, %rax
        movabsq $g_TM_BYTES, %rbx
        movq %rax, (%rbx)
        movq $0, %rax
        movabsq $g_TM_FAULTS, %rbx
        movq %rax, (%rbx)
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0x100, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L8
        movq $0, %rax
        movabsq $g_TM_BYTES, %rbx
        movq %rax, (%rbx)
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L8:
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $229, %rax
        pushq %rax
        call f_tm_fill
        addq $24, %rsp
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_write
        addq $40, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_inside:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_head
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_holds:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_head
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_sound:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -8(%rbp)
        movq 16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $0x5B4E, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L12
        movq 16(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L12:
        testq %rax, %rax
        jz L10
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L10:
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_head
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L15
        movq -8(%rbp), %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
L15:
        testq %rax, %rax
        jz L13
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L13:
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L16
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0x5D4E, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L16:
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_next:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_sound
        addq $8, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L19
        movq 16(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L19:
        testq %rax, %rax
        jz L17
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L17:
        movq 16(%rbp), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 16(%rbp)
        movq 16(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L20
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L20:
        movq 16(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_find:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L22
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L22:
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -8(%rbp)
L24:
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L25
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L28
        movq 16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L28:
        testq %rax, %rax
        jz L26
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L26:
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -8(%rbp)
        jmp L24
L25:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_free:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -16(%rbp)
L29:
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L31
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L31:
        testq %rax, %rax
        jz L30
        movq -16(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L32
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L32:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -16(%rbp)
        jmp L29
L30:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_largest:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -16(%rbp)
L34:
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L36
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L36:
        testq %rax, %rax
        jz L35
        movq -16(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L39
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L40
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
L40:
L39:
        testq %rax, %rax
        jz L37
        movq -16(%rbp), %rax
        movq %rax, -8(%rbp)
L37:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -16(%rbp)
        jmp L34
L35:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_may:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        call f_tm_free
        movq %rax, -8(%rbp)
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L41
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L41:
        movq -8(%rbp), %rax
        pushq %rax
        movq $0x1000, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L43
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L43:
        movq -8(%rbp), %rax
        pushq %rax
        movq $4, %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        pushq %rax
        movq $3, %rax
        popq %rbx
        imulq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_give:
        pushq %rbp
        movq %rsp, %rbp
        subq $64, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L47
        movq 40(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L47
        movq 48(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L47
        movq 40(%rbp), %rax
        pushq %rax
        movq 48(%rbp), %rax
        pushq %rax
        call f_tm_may
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
L47:
        testq %rax, %rax
        jz L45
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L45:
        call f_tm_head
        pushq %rax
        movq 40(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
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
        movq %rax, -8(%rbp)
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -16(%rbp)
L48:
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L49
        movq -16(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L52
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L52
        movq 16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L53
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L53:
L52:
        testq %rax, %rax
        jz L50
        jmp L49
L50:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -16(%rbp)
        jmp L48
L49:
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L54
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L54:
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        call f_tm_head
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L56
        movq -24(%rbp), %rax
        movq %rax, -8(%rbp)
L56:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        movq %rax, -32(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_head
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -40(%rbp)
        movq $0, %rax
        movq %rax, -48(%rbp)
        movq $0, %rax
        movq %rax, -56(%rbp)
        movq -40(%rbp), %rax
        movq %rax, -64(%rbp)
L58:
        movq -56(%rbp), %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L60
        movq -32(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $229, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L61
        movq $1, %rax
        movq %rax, -48(%rbp)
L61:
L59:
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -56(%rbp)
        jmp L58
L60:
        movq -48(%rbp), %rax
        testq %rax, %rax
        jz L63
        movabsq $g_TM_FAULTS, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movabsq $g_TM_FAULTS, %rbx
        movq %rax, (%rbx)
        movabsq $s_1, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
L63:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L65
        movq -16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_write
        addq $40, %rsp
L65:
        movq -16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq 48(%rbp), %rax
        pushq %rax
        movq 32(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        call f_tm_write
        addq $40, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_head
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_fill
        addq $24, %rsp
        movq -32(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_take:
        pushq %rbp
        movq %rsp, %rbp
        subq $40, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L69
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L69
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L69:
        testq %rax, %rax
        jz L67
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L67:
        movq -8(%rbp), %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -24(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        movq -32(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L72
        movq -32(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L72
        movq -32(%rbp), %rax
        pushq %rax
        call f_tm_sound
        addq $8, %rsp
L72:
        testq %rax, %rax
        jz L70
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
L70:
        movq -8(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L75
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0x5D4E, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L75:
        testq %rax, %rax
        jz L73
        movq -8(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L78
        movq -40(%rbp), %rax
        pushq %rax
        call f_tm_sound
        addq $8, %rsp
        testq %rax, %rax
        jz L78
        movq -40(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L78:
        testq %rax, %rax
        jz L76
        movq -40(%rbp), %rax
        movq %rax, -16(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
L76:
L73:
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq $229, %rax
        pushq %rax
        call f_tm_fill
        addq $24, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_write
        addq $40, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_hand:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L81
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq 24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L81
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jnz L81
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L81:
        testq %rax, %rax
        jz L79
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L79:
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        movq %rax, (%rbx)
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_lock:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L84
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L84
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L84:
        testq %rax, %rax
        jz L82
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L82:
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        movq %rax, (%rbx)
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_whose:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L85
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L85:
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_off:
        pushq %rbp
        movq %rsp, %rbp
        subq $24, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq $1, %rax
        movq %rax, -16(%rbp)
L87:
        movq -16(%rbp), %rax
        testq %rax, %rax
        jz L89
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L89:
        testq %rax, %rax
        jz L88
        movq $0, %rax
        movq %rax, -16(%rbp)
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L90:
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L91
        movq -24(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq 24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L94
        movq 16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L95
        movq -24(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L95:
L94:
        testq %rax, %rax
        jz L92
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        call f_tm_take
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movq $1, %rax
        movq %rax, -16(%rbp)
        jmp L91
L92:
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -24(%rbp)
        jmp L90
L91:
        jmp L87
L88:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_leave:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L96
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L96:
        movq 16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_off
        addq $16, %rsp
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_end_call:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L98
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L98:
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_tm_off
        addq $16, %rsp
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_list:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L100
        movabsq $s_2, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L100:
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -8(%rbp)
L102:
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L103
        movabsq $s_3, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movabsq $s_4, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movabsq $s_5, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L104
        movabsq $s_6, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        jmp L105
L104:
        movabsq $s_7, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L106
        movabsq $s_8, %rax
        jmp L107
L106:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L108
        movabsq $s_9, %rax
        jmp L109
L108:
        movq -16(%rbp), %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L110
        movabsq $s_10, %rax
        jmp L111
L110:
        movabsq $s_11, %rax
L111:
L109:
L107:
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L112
        movabsq $s_12, %rax
        jmp L113
L112:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L114
        movabsq $s_13, %rax
        jmp L115
L114:
        movq -16(%rbp), %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L116
        movabsq $s_14, %rax
        jmp L117
L116:
        movq -16(%rbp), %rax
        pushq %rax
        movq $4, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L118
        movabsq $s_15, %rax
        jmp L119
L118:
        movabsq $s_16, %rax
L119:
L117:
L115:
L113:
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
L105:
        call f_tm_nl
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -8(%rbp)
        jmp L102
L103:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_tm_check:
        pushq %rbp
        movq %rsp, %rbp
        subq $64, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movq $0, %rax
        movq %rax, -16(%rbp)
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L120:
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L122
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L122:
        testq %rax, %rax
        jz L121
        movq -24(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -32(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_sound
        addq $8, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L123
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movabsq $s_17, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movq -24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $0x5B4E, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L127
        movq -24(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_seal
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L127:
        testq %rax, %rax
        jz L125
        movabsq $s_18, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L125:
        movabsq $s_19, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movabsq $s_20, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
        jmp L124
L123:
        movq -24(%rbp), %rax
        pushq %rax
        movq $16, %rax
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
        jz L128
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        movq %rax, -40(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        movq %rax, -48(%rbp)
        movq $0, %rax
        movq %rax, -56(%rbp)
        movq -48(%rbp), %rax
        movq %rax, -64(%rbp)
L130:
        movq -56(%rbp), %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L132
        movq -40(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $229, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L133
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movabsq $s_21, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -40(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movabsq $g_TM_FROM, %rbx
        movq (%rbx), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
        jmp L132
L133:
L131:
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -56(%rbp)
        jmp L130
L132:
L128:
L124:
        movq -16(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_next
        addq $8, %rsp
        movq %rax, -24(%rbp)
        jmp L120
L121:
        movq -16(%rbp), %rax
        pushq %rax
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L135
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        movabsq $s_23, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        call f_tm_nl
L135:
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_puts:
        pushq %rbp
        movq %rsp, %rbp
L137:
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L138
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        call rt_putc
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 16(%rbp)
        jmp L137
L138:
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
        jz L139
        movq $45, %rax
        call rt_putc
        movq 16(%rbp), %rax
        negq %rax
        movq %rax, 16(%rbp)
L139:
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L141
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
L141:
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
L143:
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L145
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L145:
        testq %rax, %rax
        jz L144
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
        jmp L143
L144:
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
L146:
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
        jz L147
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L146
L147:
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
L148:
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L150
        movq $32, %rax
        call rt_putc
L149:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L148
L150:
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
        jz L151
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L151:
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
L153:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L155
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
        jz L156
        movq -16(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L156:
L154:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L153
L155:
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
        jz L158
        movq 24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_24, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L158:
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
        movabsq $s_25, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_0, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_22, %rax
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
        movabsq $s_26, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $2, %rax
        movq %rax, -8(%rbp)
        movq $100, %rax
        movq %rax, -32(%rbp)
L160:
        movq -8(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L162
        movq $2, %rax
        movq %rax, -16(%rbp)
        movq $1, %rax
        movq %rax, -24(%rbp)
L163:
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
        jz L164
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
        jz L165
        movq $0, %rax
        movq %rax, -24(%rbp)
        jmp L164
L165:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L163
L164:
        movq -24(%rbp), %rax
        testq %rax, %rax
        jz L167
        movq $32, %rax
        call rt_putc
        movq -8(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
L167:
L161:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L160
L162:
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
        movabsq $s_27, %rax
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
L169:
        movq -24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L171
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
L170:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L169
L171:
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
L172:
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L174
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L173:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L172
L174:
        movabsq $s_28, %rax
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
        jz L175
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L175:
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
        movabsq $s_29, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_MOVES, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_30, %rax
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
        jz L177
        movabsq $s_31, %rax
        movq %rax, 16(%rbp)
L177:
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
        jz L179
        movq $31, %rax
        movq %rax, -8(%rbp)
L179:
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -40(%rbp)
L181:
        movq -16(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L183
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
L182:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L181
L183:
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
L184:
        movq -16(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L186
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
L187:
        movq -24(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L189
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
        jz L190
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
L190:
L188:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L187
L189:
L185:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L184
L186:
        movabsq $s_32, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $b_WORK, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_33, %rax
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
        movabsq $s_34, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $64, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_35, %rax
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
        movabsq $s_36, %rax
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
        movabsq $s_37, %rax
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
        movabsq $s_38, %rax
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
        movabsq $s_39, %rax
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
        movabsq $s_40, %rax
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
        movabsq $s_41, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        notq %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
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
f_room:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L192
        movabsq $s_42, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L192:
        call f_tm_largest
        movq %rax, -8(%rbp)
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L194
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        movq %rax, -16(%rbp)
        movabsq $g_OWNER, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_tm_may
        addq $8, %rsp
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L196
        movabsq $g_OWNER, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_tm_may
        addq $8, %rsp
        movq %rax, -16(%rbp)
L196:
L194:
        movq -16(%rbp), %rax
        pushq %rax
        movq $64, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L198
        movabsq $s_43, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L198:
        movabsq $s_44, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_45, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_46, %rax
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
L200:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L201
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
        jz L202
        jmp L200
L202:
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
        jz L206
        movq -24(%rbp), %rax
        pushq %rax
        movq $57, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L206:
        testq %rax, %rax
        jz L204
        movq -24(%rbp), %rax
        pushq %rax
        movq $48, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L205
L204:
        movq -24(%rbp), %rax
        pushq %rax
        movq $97, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L209
        movq -24(%rbp), %rax
        pushq %rax
        movq $102, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L209:
        testq %rax, %rax
        jz L207
        movq -24(%rbp), %rax
        pushq %rax
        movq $87, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L208
L207:
        movq -24(%rbp), %rax
        pushq %rax
        movq $65, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L212
        movq -24(%rbp), %rax
        pushq %rax
        movq $70, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L212:
        testq %rax, %rax
        jz L210
        movq -24(%rbp), %rax
        pushq %rax
        movq $55, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L211
L210:
        movq -24(%rbp), %rax
        pushq %rax
        movq $46, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L213
        movq $-1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L213:
L211:
L208:
L205:
        movq -32(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L215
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
L215:
        jmp L200
L201:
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
        subq $72, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L217
        call f_room
        movq %rbp, %rsp
        popq %rbp
        ret
L217:
        movq $72, %rax
        movq %rax, -8(%rbp)
        movabsq $s_47, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -16(%rbp)
L219:
        movq -16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L220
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
        jz L221
        movabsq $s_48, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L221:
        movabsq $b_HEADBUF, %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L219
L220:
        movabsq $b_HEADBUF, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -24(%rbp)
        movabsq $b_HEADBUF, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -32(%rbp)
        movabsq $b_HEADBUF, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $79, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L223
        movabsq $b_HEADBUF, %rax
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
        jz L223
        movabsq $b_HEADBUF, %rax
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
        jz L223
        movabsq $b_HEADBUF, %rax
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
L223:
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        testq %rax, %rax
        jz L224
        movabsq $b_HEADBUF, %rax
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
        testq %rax, %rax
        jz L224
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L224
        movq -32(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L224
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L224:
        movq %rax, -40(%rbp)
        movq $0, %rax
        movq %rax, -48(%rbp)
        movq -40(%rbp), %rax
        testq %rax, %rax
        jz L225
        movabsq $g_OWNER, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movabsq $b_HEADBUF, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        movq %rax, -48(%rbp)
L225:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L227
        movq $0, %rax
        movq %rax, -64(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -72(%rbp)
L229:
        movq -64(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L231
        movq -48(%rbp), %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movabsq $b_HEADBUF, %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movzbq (%rax), %rax
        popq %rbx
        movb %al, (%rbx)
L230:
        movq -64(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -64(%rbp)
        jmp L229
L231:
L227:
L232:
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
        jz L234
        jmp L233
L234:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L238
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L238:
        testq %rax, %rax
        jz L236
        movq -48(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
L236:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L232
L233:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L241
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L241:
        testq %rax, %rax
        jz L239
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L242
        movq -48(%rbp), %rax
        pushq %rax
        call f_tm_take
        addq $8, %rsp
L242:
        movabsq $s_49, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L239:
        movq -48(%rbp), %rax
        pushq %rax
        call f_tm_lock
        addq $8, %rsp
        movq -48(%rbp), %rax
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
        movq -48(%rbp), %rax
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
        movq -48(%rbp), %rax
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
        movq -48(%rbp), %rax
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
        movq -48(%rbp), %rax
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
        movabsq $g_OWNER, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movabsq $g_OWNER, %rbx
        movq %rax, (%rbx)
        movabsq $s_50, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -48(%rbp), %rax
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
        movabsq $s_51, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_52, %rax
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
f_drop:
        pushq %rbp
        movq %rsp, %rbp
        subq $40, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        call f_find
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L244
        movabsq $s_53, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L244:
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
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
        jz L246
        movq -8(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        movq %rax, -16(%rbp)
L246:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L248
        movabsq $s_54, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L248:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_leave
        addq $8, %rsp
        movabsq $b_CAB, %rax
        pushq %rax
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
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
        movq %rax, -24(%rbp)
L250:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L251
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq $5, %rax
        movq %rax, -40(%rbp)
L252:
        movq -32(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L254
        movq -8(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $5, %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        movq %rax, (%rbx)
L253:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L252
L254:
        movq -8(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L250
L251:
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movabsq $g_COUNT, %rbx
        movq %rax, (%rbx)
        movabsq $s_55, %rax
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
f_trial:
        pushq %rbp
        movq %rsp, %rbp
        subq $48, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L255
        movabsq $s_56, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L255:
        movq $7, %rax
        pushq %rax
        movq $100, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        movq %rax, -8(%rbp)
        movq $7, %rax
        pushq %rax
        movq $0x3E8, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        movq %rax, -16(%rbp)
        movq $8, %rax
        pushq %rax
        movq $64, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        movq %rax, -24(%rbp)
        movabsq $s_57, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_tm_list
        movabsq $s_58, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_59, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $9, %rax
        pushq %rax
        call f_tm_hand
        addq $16, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_60, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_61, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $7, %rax
        pushq %rax
        call f_tm_free
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L257
        movabsq $s_62, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L258
L257:
        movabsq $s_63, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L258:
        movabsq $s_64, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $7, %rax
        pushq %rax
        call f_tm_end_call
        addq $8, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_65, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_66, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -32(%rbp)
        movq -32(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -40(%rbp)
        call f_tm_largest
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -48(%rbp)
        movq -40(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movb %al, (%rbx)
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_67, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq -40(%rbp), %rax
        pushq %rax
        movq $0x5D4E, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -48(%rbp), %rax
        pushq %rax
        movq $229, %rax
        popq %rbx
        movb %al, (%rbx)
        movq $7, %rax
        pushq %rax
        call f_tm_leave
        addq $8, %rsp
        movq $9, %rax
        pushq %rax
        call f_tm_leave
        addq $8, %rsp
        movabsq $s_68, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_69, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_tm_list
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
L259:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L261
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
        movabsq $s_70, %rax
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
L260:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L259
L261:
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
        movabsq $s_71, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L262:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L264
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
        jz L267
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movabsq $s_72, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L267:
        testq %rax, %rax
        jz L265
        movabsq $s_70, %rax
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
        movabsq $s_73, %rax
        pushq %rax
        call f_run
        addq $16, %rsp
L265:
L263:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L262
L264:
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
L268:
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
        jz L270
        jmp L268
L270:
        movq -16(%rbp), %rax
        pushq %rax
        movq $13, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L272
        jmp L269
L272:
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L276
        movq -16(%rbp), %rax
        pushq %rax
        movq $127, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L276:
        testq %rax, %rax
        jz L274
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L277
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
L277:
        jmp L268
L274:
        movq -16(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L281
        movq -8(%rbp), %rax
        pushq %rax
        movq $78, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L281:
        testq %rax, %rax
        jz L279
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
L279:
        jmp L268
L269:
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
L282:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L284
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L284:
        testq %rax, %rax
        jz L283
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L282
L283:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L285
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
L287:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L288
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L287
L288:
L285:
        movabsq $b_LINE, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L289
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L289:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_74, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L291
        movabsq $s_75, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_76, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_77, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_78, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_79, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_80, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_81, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_82, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_83, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_84, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_85, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_86, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L291:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_87, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L293
        call f_listing
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L293:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_88, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L295
        call f_selftest
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L295:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_89, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L297
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L297:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_90, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L299
        call f_room
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L299:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_91, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L301
        call f_load
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L301:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_92, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L303
        movq -8(%rbp), %rax
        pushq %rax
        call f_drop
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L303:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_93, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L305
        call f_tm_list
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L305:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_94, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L307
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_95, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L307:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_96, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L309
        call f_trial
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L309:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_97, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jnz L313
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_98, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
L313:
        testq %rax, %rax
        jz L311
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
        jz L314
        movabsq $s_53, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L315
L314:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_98, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L316
        movabsq $s_99, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_100, %rax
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
        movabsq $s_101, %rax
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
        jmp L317
L316:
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
        jz L318
        movabsq $s_102, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L319
L318:
        movq -24(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L319:
L317:
L315:
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L311:
        movabsq $b_LINE, %rax
        movq %rax, -16(%rbp)
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_103, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L320
        movq -8(%rbp), %rax
        movq %rax, -16(%rbp)
L322:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L324
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L324:
        testq %rax, %rax
        jz L323
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L322
L323:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L325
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
L325:
L320:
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
        jz L327
        movabsq $s_104, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L327:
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
        movabsq $s_105, %rax
        pushq %rax
        movabsq $s_106, %rax
        pushq %rax
        movabsq $s_107, %rax
        pushq %rax
        movabsq $s_108, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_109, %rax
        pushq %rax
        movabsq $s_106, %rax
        pushq %rax
        movabsq $s_110, %rax
        pushq %rax
        movabsq $s_111, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_112, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_114, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hello, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_115, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_116, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_primes, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_117, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_118, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_fib, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_119, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_120, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_total, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_121, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_122, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hanoi, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_123, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_124, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_sort, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_125, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_126, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_bits, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_72, %rax
        pushq %rax
        movabsq $s_113, %rax
        pushq %rax
        movabsq $s_127, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_echo, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        call f_nl
        movabsq $b_SLOTS, %rax
        pushq %rax
        movq $0x40000, %rax
        pushq %rax
        call f_tm_start
        addq $16, %rsp
        movabsq $s_128, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_0, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_129, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_130, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_131, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_132, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_selftest
L329:
        movabsq $s_133, %rax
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
        jz L331
        jmp L330
L331:
        jmp L329
L330:
        movabsq $s_134, %rax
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
        .ascii "Trainman: memory nobody had was written to; the bank is cleared and given."
        .byte 0
s_2:
        .ascii "  Trainman has no memory to give on this machine."
        .byte 0
s_3:
        .ascii "  at "
        .byte 0
s_4:
        .ascii ": "
        .byte 0
s_5:
        .ascii " bytes, "
        .byte 0
s_6:
        .ascii "nobody"
        .byte 39
        .ascii "s"
        .byte 0
s_7:
        .ascii "owner "
        .byte 0
s_8:
        .ascii ", code"
        .byte 0
s_9:
        .ascii ", data"
        .byte 0
s_10:
        .ascii ", code locked"
        .byte 0
s_11:
        .ascii ", ?"
        .byte 0
s_12:
        .ascii ", to the end of the call"
        .byte 0
s_13:
        .ascii ", to the end of the program"
        .byte 0
s_14:
        .ascii ", until given back"
        .byte 0
s_15:
        .ascii ", for good"
        .byte 0
s_16:
        .ascii ", no ticket"
        .byte 0
s_17:
        .ascii "  the bank at "
        .byte 0
s_18:
        .ascii ": its head was written over - the row cannot be walked past it."
        .byte 0
s_19:
        .ascii ": its end was written over (owner "
        .byte 0
s_20:
        .ascii " ran past what he was given)."
        .byte 0
s_21:
        .ascii "  memory nobody has was written to, at "
        .byte 0
s_22:
        .ascii "."
        .byte 0
s_23:
        .ascii "  the banks do not add up to the memory taken."
        .byte 0
s_24:
        .ascii ": an object with no socket (show it, or read its meta)."
        .byte 0
s_25:
        .ascii "Hello from an object of NinuxOS on "
        .byte 0
s_26:
        .ascii "Primes below 100:"
        .byte 0
s_27:
        .ascii "Fibonacci:"
        .byte 0
s_28:
        .ascii "1 + 2 + ... + 100 = "
        .byte 0
s_29:
        .ascii "Ten discs of Hanoi moved in "
        .byte 0
s_30:
        .ascii " moves."
        .byte 0
s_31:
        .ascii "functional objects"
        .byte 0
s_32:
        .ascii "Its letters in order: ["
        .byte 0
s_33:
        .ascii "]"
        .byte 0
s_34:
        .ascii "A word of this machine: "
        .byte 0
s_35:
        .ascii " bits. 7 * -6 = "
        .byte 0
s_36:
        .ascii ", 1 << 12 = "
        .byte 0
s_37:
        .ascii ", 30000 >> 3 = "
        .byte 0
s_38:
        .ascii ", 30000 // 7 = "
        .byte 0
s_39:
        .ascii ", 30000 % 7 = "
        .byte 0
s_40:
        .ascii ", 12 ^ 7 = "
        .byte 0
s_41:
        .ascii ", ~12 = "
        .byte 0
s_42:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."
        .byte 0
s_43:
        .ascii "Trainman has no bank to give now."
        .byte 0
s_44:
        .ascii "An object that comes now is to lie at "
        .byte 0
s_45:
        .ascii "; "
        .byte 0
s_46:
        .ascii " bytes are free."
        .byte 0
s_47:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."
        .byte 0
s_48:
        .ascii "That was too short to be an object."
        .byte 0
s_49:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."
        .byte 0
s_50:
        .ascii "Taken into the cabinet: "
        .byte 0
s_51:
        .ascii ", "
        .byte 0
s_52:
        .ascii " bytes."
        .byte 0
s_53:
        .ascii "No such object in the cabinet."
        .byte 0
s_54:
        .ascii "That object is part of the seed itself: it does not leave."
        .byte 0
s_55:
        .ascii "Gone from the cabinet; its bank is nobody"
        .byte 39
        .ascii "s again."
        .byte 0
s_56:
        .ascii "Trainman has no memory to give on this machine."
        .byte 0
s_57:
        .ascii "Three banks given: two to owner 7, one to owner 8."
        .byte 0
s_58:
        .ascii "An address inside the second is owner "
        .byte 0
s_59:
        .byte 39
        .ascii "s. The third is handed over: now owner "
        .byte 0
s_60:
        .byte 39
        .ascii "s."
        .byte 0
s_61:
        .ascii "Owner 7 asks for all there is: "
        .byte 0
s_62:
        .ascii "refused - a passenger gets a share of what is left, not all."
        .byte 0
s_63:
        .ascii "GIVEN - that is wrong."
        .byte 0
s_64:
        .ascii "The call of owner 7 ends: "
        .byte 0
s_65:
        .ascii " bank comes back."
        .byte 0
s_66:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"
        .byte 0
s_67:
        .ascii " faults found."
        .byte 0
s_68:
        .ascii "Set right, and owners 7 and 9 leave: "
        .byte 0
s_69:
        .ascii " faults. The row now:"
        .byte 0
s_70:
        .ascii "  "
        .byte 0
s_71:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_72:
        .ascii "echo"
        .byte 0
s_73:
        .byte 0
s_74:
        .ascii "help"
        .byte 0
s_75:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_76:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_77:
        .ascii "meta NAME       its META"
        .byte 0
s_78:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_79:
        .ascii "selftest        every program called"
        .byte 0
s_80:
        .ascii "room            where an object that comes later is to lie"
        .byte 0
s_81:
        .ascii "load            an object taken from the serial line into the cabinet"
        .byte 0
s_82:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"
        .byte 0
s_83:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"
        .byte 0
s_84:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"
        .byte 0
s_85:
        .ascii "trainman        the conductor tried"
        .byte 0
s_86:
        .ascii "off             the machine stops"
        .byte 0
s_87:
        .ascii "list"
        .byte 0
s_88:
        .ascii "selftest"
        .byte 0
s_89:
        .ascii "off"
        .byte 0
s_90:
        .ascii "room"
        .byte 0
s_91:
        .ascii "load"
        .byte 0
s_92:
        .ascii "drop"
        .byte 0
s_93:
        .ascii "banks"
        .byte 0
s_94:
        .ascii "check"
        .byte 0
s_95:
        .ascii " faults in the row of banks."
        .byte 0
s_96:
        .ascii "trainman"
        .byte 0
s_97:
        .ascii "show"
        .byte 0
s_98:
        .ascii "meta"
        .byte 0
s_99:
        .ascii "name:"
        .byte 0
s_100:
        .ascii "  type:"
        .byte 0
s_101:
        .ascii "  what:"
        .byte 0
s_102:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_103:
        .ascii "run"
        .byte 0
s_104:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_105:
        .ascii "readme"
        .byte 0
s_106:
        .ascii "text"
        .byte 0
s_107:
        .ascii "what this is"
        .byte 0
s_108:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_109:
        .ascii "rules"
        .byte 0
s_110:
        .ascii "the rules of the system"
        .byte 0
s_111:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_112:
        .ascii "hello"
        .byte 0
s_113:
        .ascii "app"
        .byte 0
s_114:
        .ascii "a greeting"
        .byte 0
s_115:
        .ascii "primes"
        .byte 0
s_116:
        .ascii "the primes below 100"
        .byte 0
s_117:
        .ascii "fib"
        .byte 0
s_118:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_119:
        .ascii "total"
        .byte 0
s_120:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_121:
        .ascii "hanoi"
        .byte 0
s_122:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_123:
        .ascii "sort"
        .byte 0
s_124:
        .ascii "the letters of a text put in order"
        .byte 0
s_125:
        .ascii "bits"
        .byte 0
s_126:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_127:
        .ascii "what was typed, said back"
        .byte 0
s_128:
        .ascii "NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_129:
        .ascii "Cabinet: "
        .byte 0
s_130:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_131:
        .ascii "Trainman holds "
        .byte 0
s_132:
        .ascii " bytes of memory: every one of them lies in a bank."
        .byte 0
s_133:
        .ascii "ninux> "
        .byte 0
s_134:
        .ascii "The machine stops."
        .byte 0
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
boot_stack_top:
bss_end:
