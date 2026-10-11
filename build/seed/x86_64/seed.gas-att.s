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
f_vt_at:
        pushq %rbp
        movq %rsp, %rbp
        movq 24(%rbp), %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_new:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_tm_give
        addq $40, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L137
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L137:
        movq -8(%rbp), %rax
        pushq %rax
        movq $0x7B56, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_set:
        pushq %rbp
        movq %rsp, %rbp
        subq $8, %rsp
        movq 48(%rbp), %rax
        pushq %rax
        movq 40(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq 32(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 24(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq 40(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_put:
        pushq %rbp
        movq %rsp, %rbp
        movq 32(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_get:
        pushq %rbp
        movq %rsp, %rbp
        movq 24(%rbp), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        pushq %rax
        movq $24, %rax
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
f_vt_row:
        pushq %rbp
        movq %rsp, %rbp
        subq $16, %rsp
        movq 32(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L141
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        pushq %rax
        movq 16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L141:
        testq %rax, %rax
        jz L139
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L139:
        movq -8(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L144
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_inside
        addq $8, %rsp
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L144:
        testq %rax, %rax
        jz L142
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L142:
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        pushq %rax
        movq $8, %rax
        popq %rbx
        xchgq %rbx, %rax
        cqto
        idivq %rbx
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_check:
        pushq %rbp
        movq %rsp, %rbp
        subq $80, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq 16(%rbp), %rax
        pushq %rax
        call f_tm_find
        addq $8, %rsp
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L147
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L147
        movq -16(%rbp), %rax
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
        jnz L147
        movq 16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $0x7B56, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L147:
        testq %rax, %rax
        jz L145
        movq $-1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L145:
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L150
        movq $3, %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_holds
        addq $8, %rsp
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
L150:
        testq %rax, %rax
        jz L148
        movq $-1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L148:
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq -24(%rbp), %rax
        movq %rax, -80(%rbp)
L151:
        movq -32(%rbp), %rax
        pushq %rax
        movq -80(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L153
        movq 16(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        movq (%rax), %rax
        movq %rax, -48(%rbp)
        movq -40(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -56(%rbp)
        movq -40(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -64(%rbp)
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L156
        movq -48(%rbp), %rax
        pushq %rax
        movq $15, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
L156:
        testq %rax, %rax
        jz L154
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L154:
        movq -48(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L157
        movq -56(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L161
        movq -56(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L161
        movq -64(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L161
        movq -64(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
L161:
        testq %rax, %rax
        jz L159
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L159:
        movq -48(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L164
        movq -56(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L165
        movq -64(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
L165:
L164:
        testq %rax, %rax
        jz L162
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L162:
L157:
        movq -48(%rbp), %rax
        pushq %rax
        movq $11, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L166
        movq 16(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_vt_row
        addq $24, %rsp
        movq %rax, -72(%rbp)
        movq -72(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L170
        movq 16(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_vt_row
        addq $24, %rsp
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L170:
        testq %rax, %rax
        jz L168
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L168:
        movq -48(%rbp), %rax
        pushq %rax
        movq $14, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L173
        movq 16(%rbp), %rax
        pushq %rax
        movq -64(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_vt_row
        addq $24, %rsp
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L173:
        testq %rax, %rax
        jz L171
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L171:
L166:
L152:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L151
L153:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_work:
        pushq %rbp
        movq %rsp, %rbp
        subq $80, %rsp
        movq 32(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        movq (%rax), %rax
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L174
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L174:
        movq -16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L176
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L176:
        movq 32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        movq %rax, -24(%rbp)
        movq 32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        movq %rax, -32(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $11, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L178
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -48(%rbp)
        movq $0, %rax
        movq %rax, -56(%rbp)
        movq 32(%rbp), %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        movq 16(%rbp), %rax
        pushq %rax
        call f_vt_row
        addq $24, %rsp
        movq %rax, -80(%rbp)
L180:
        movq -56(%rbp), %rax
        pushq %rax
        movq -80(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L182
        movq -24(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -64(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $14, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L183
        movq -64(%rbp), %rax
        pushq %rax
        movq $-1, %rax
        popq %rbx
        xorq %rbx, %rax
        movq %rax, -64(%rbp)
        jmp L184
L183:
        movq -32(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -72(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $11, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L185
        movq -64(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        andq %rbx, %rax
        movq %rax, -64(%rbp)
        jmp L186
L185:
        movq -16(%rbp), %rax
        pushq %rax
        movq $12, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L187
        movq -64(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        orq %rbx, %rax
        movq %rax, -64(%rbp)
        jmp L188
L187:
        movq -64(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        xorq %rbx, %rax
        movq %rax, -64(%rbp)
L188:
L186:
L184:
        movq -48(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
L181:
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -56(%rbp)
        jmp L180
L182:
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L178:
        movq $0, %rax
        movq %rax, -40(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L189
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        andq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L190
L189:
        movq -16(%rbp), %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L191
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        orq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L192
L191:
        movq -16(%rbp), %rax
        pushq %rax
        movq $4, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L193
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        xorq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L194
L193:
        movq -16(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L195
        movq -24(%rbp), %rax
        pushq %rax
        movq $-1, %rax
        popq %rbx
        xorq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L196
L195:
        movq -16(%rbp), %rax
        pushq %rax
        movq $6, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L197
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L198
L197:
        movq -16(%rbp), %rax
        pushq %rax
        movq $7, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L199
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -40(%rbp)
        jmp L200
L199:
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L201
        movq -24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L203
        movq $1, %rax
        movq %rax, -40(%rbp)
L203:
        jmp L202
L201:
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -40(%rbp)
        movq -24(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L205
        movq -32(%rbp), %rax
        movq %rax, -40(%rbp)
L205:
L202:
L200:
L198:
L196:
L194:
L192:
L190:
        movq -8(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        movq %rax, (%rbx)
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_run:
        pushq %rbp
        movq %rsp, %rbp
        subq $72, %rsp
        movq 24(%rbp), %rax
        pushq %rax
        call f_vt_check
        addq $8, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L207
        movabsq $g_VT_REFUSED, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movabsq $g_VT_REFUSED, %rbx
        movq %rax, (%rbx)
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L207:
        movq 24(%rbp), %rax
        pushq %rax
        call f_tm_whose
        addq $8, %rsp
        movq %rax, -8(%rbp)
        movq 24(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -16(%rbp)
        movq $0, %rax
        movq %rax, -24(%rbp)
        movq 16(%rbp), %rax
        movq %rax, -48(%rbp)
L209:
        movq -24(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L211
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq -16(%rbp), %rax
        movq %rax, -56(%rbp)
L212:
        movq -32(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L214
        movq 24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        pushq %rax
        call f_vt_work
        addq $24, %rsp
L213:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L212
L214:
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq -16(%rbp), %rax
        movq %rax, -64(%rbp)
L215:
        movq -32(%rbp), %rax
        pushq %rax
        movq -64(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L217
        movq 24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L218
        movq -40(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        popq %rbx
        movq %rax, (%rbx)
L218:
L216:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L215
L217:
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq -16(%rbp), %rax
        movq %rax, -72(%rbp)
L220:
        movq -32(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L222
        movq 24(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L223
        movq -40(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -40(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        movq %rax, (%rbx)
L223:
L221:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L220
L222:
        movq 24(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq 24(%rbp), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        popq %rbx
        movq %rax, (%rbx)
L210:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L209
L211:
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_name:
        pushq %rbp
        movq %rsp, %rbp
        movq 16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L225
        movabsq $s_24, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L225:
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L227
        movabsq $s_25, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L227:
        movq 16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L229
        movabsq $s_26, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L229:
        movq 16(%rbp), %rax
        pushq %rax
        movq $3, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L231
        movabsq $s_27, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L231:
        movq 16(%rbp), %rax
        pushq %rax
        movq $4, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L233
        movabsq $s_28, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L233:
        movq 16(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L235
        movabsq $s_29, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L235:
        movq 16(%rbp), %rax
        pushq %rax
        movq $6, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L237
        movabsq $s_30, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L237:
        movq 16(%rbp), %rax
        pushq %rax
        movq $7, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L239
        movabsq $s_31, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L239:
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L241
        movabsq $s_32, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L241:
        movq 16(%rbp), %rax
        pushq %rax
        movq $9, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L243
        movabsq $s_33, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L243:
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L245
        movabsq $s_34, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L245:
        movq 16(%rbp), %rax
        pushq %rax
        movq $11, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L247
        movabsq $s_35, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L247:
        movq 16(%rbp), %rax
        pushq %rax
        movq $12, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L249
        movabsq $s_36, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L249:
        movq 16(%rbp), %rax
        pushq %rax
        movq $13, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L251
        movabsq $s_37, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L251:
        movq 16(%rbp), %rax
        pushq %rax
        movq $14, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L253
        movabsq $s_38, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L253:
        movabsq $s_39, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
f_vt_list:
        pushq %rbp
        movq %rsp, %rbp
        subq $40, %rsp
        movq 16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        movq %rax, -8(%rbp)
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -40(%rbp)
L255:
        movq -16(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L257
        movq 16(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        pushq %rax
        call f_vt_at
        addq $16, %rsp
        movq %rax, -24(%rbp)
        movq -24(%rbp), %rax
        movq (%rax), %rax
        movq %rax, -32(%rbp)
        movabsq $s_40, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movabsq $s_4, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        call f_vt_name
        addq $8, %rsp
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L258
        movabsq $s_41, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
        movq -32(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L262
        movq -32(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L262
        movq -32(%rbp), %rax
        pushq %rax
        movq $14, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L262:
        testq %rax, %rax
        jz L260
        movabsq $s_42, %rax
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
L260:
L258:
        movq -32(%rbp), %rax
        pushq %rax
        movq $11, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L263
        movabsq $s_43, %rax
        pushq %rax
        call f_tm_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_tm_putn
        addq $8, %rsp
L263:
        call f_tm_nl
L256:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L255
L257:
        movq $0, %rax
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
L265:
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L266
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        call rt_putc
        movq 16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, 16(%rbp)
        jmp L265
L266:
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
        jz L267
        movq $45, %rax
        call rt_putc
        movq 16(%rbp), %rax
        negq %rax
        movq %rax, 16(%rbp)
L267:
        movq 16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L269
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
L269:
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
L271:
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L273
        movq 24(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq 16(%rbp), %rax
        movzbq (%rax), %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L273:
        testq %rax, %rax
        jz L272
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
        jmp L271
L272:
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
L274:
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
        jz L275
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L274
L275:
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
L276:
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L278
        movq $32, %rax
        call rt_putc
L277:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L276
L278:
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
        jz L279
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L279:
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
L281:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L283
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
        jz L284
        movq -16(%rbp), %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L284:
L282:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L281
L283:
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
        jz L286
        movq 24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_44, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L286:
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
        movabsq $s_45, %rax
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
        movabsq $s_46, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $2, %rax
        movq %rax, -8(%rbp)
        movq $100, %rax
        movq %rax, -32(%rbp)
L288:
        movq -8(%rbp), %rax
        pushq %rax
        movq -32(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L290
        movq $2, %rax
        movq %rax, -16(%rbp)
        movq $1, %rax
        movq %rax, -24(%rbp)
L291:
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
        jz L292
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
        jz L293
        movq $0, %rax
        movq %rax, -24(%rbp)
        jmp L292
L293:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L291
L292:
        movq -24(%rbp), %rax
        testq %rax, %rax
        jz L295
        movq $32, %rax
        call rt_putc
        movq -8(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
L295:
L289:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L288
L290:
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
        movabsq $s_47, %rax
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
L297:
        movq -24(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L299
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
L298:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L297
L299:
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
L300:
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L302
        movq -8(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
L301:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L300
L302:
        movabsq $s_48, %rax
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
        jz L303
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L303:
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
        movabsq $s_49, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_MOVES, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_50, %rax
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
        jz L305
        movabsq $s_51, %rax
        movq %rax, 16(%rbp)
L305:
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
        jz L307
        movq $31, %rax
        movq %rax, -8(%rbp)
L307:
        movq $0, %rax
        movq %rax, -16(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -40(%rbp)
L309:
        movq -16(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L311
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
L310:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L309
L311:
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
L312:
        movq -16(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L314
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
L315:
        movq -24(%rbp), %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L317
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
        jz L318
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
L318:
L316:
        movq -24(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -24(%rbp)
        jmp L315
L317:
L313:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L312
L314:
        movabsq $s_52, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $b_WORK, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_53, %rax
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
        movabsq $s_54, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq $64, %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_55, %rax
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
        movabsq $s_56, %rax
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
        movabsq $s_57, %rax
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
        movabsq $s_58, %rax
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
        movabsq $s_59, %rax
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
        movabsq $s_60, %rax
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
        movabsq $s_61, %rax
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
        jz L320
        movabsq $s_62, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L320:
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
        jz L322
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
        jz L324
        movabsq $g_OWNER, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_tm_may
        addq $8, %rsp
        movq %rax, -16(%rbp)
L324:
L322:
        movq -16(%rbp), %rax
        pushq %rax
        movq $64, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L326
        movabsq $s_63, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L326:
        movabsq $s_64, %rax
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
        movabsq $s_65, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_66, %rax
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
L328:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L329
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
        jz L330
        jmp L328
L330:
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
        jz L334
        movq -24(%rbp), %rax
        pushq %rax
        movq $57, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L334:
        testq %rax, %rax
        jz L332
        movq -24(%rbp), %rax
        pushq %rax
        movq $48, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L333
L332:
        movq -24(%rbp), %rax
        pushq %rax
        movq $97, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L337
        movq -24(%rbp), %rax
        pushq %rax
        movq $102, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L337:
        testq %rax, %rax
        jz L335
        movq -24(%rbp), %rax
        pushq %rax
        movq $87, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L336
L335:
        movq -24(%rbp), %rax
        pushq %rax
        movq $65, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L340
        movq -24(%rbp), %rax
        pushq %rax
        movq $70, %rax
        popq %rbx
        cmpq %rax, %rbx
        setle %al
        movzbq %al, %rax
L340:
        testq %rax, %rax
        jz L338
        movq -24(%rbp), %rax
        pushq %rax
        movq $55, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L339
L338:
        movq -24(%rbp), %rax
        pushq %rax
        movq $46, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L341
        movq $-1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L341:
L339:
L336:
L333:
        movq -32(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L343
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
L343:
        jmp L328
L329:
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
        jz L345
        call f_room
        movq %rbp, %rsp
        popq %rbp
        ret
L345:
        movq $72, %rax
        movq %rax, -8(%rbp)
        movabsq $s_67, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -16(%rbp)
L347:
        movq -16(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L348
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
        jz L349
        movabsq $s_68, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L349:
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
        jmp L347
L348:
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
        jz L351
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
        jz L351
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
        jz L351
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
L351:
        movq %rax, -40(%rbp)
        movq -40(%rbp), %rax
        testq %rax, %rax
        jz L352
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
        jz L352
        movq -24(%rbp), %rax
        pushq %rax
        movq -8(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L352
        movq -32(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L352
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $16, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L352:
        movq %rax, -40(%rbp)
        movq $0, %rax
        movq %rax, -48(%rbp)
        movq -40(%rbp), %rax
        testq %rax, %rax
        jz L353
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
L353:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L355
        movq $0, %rax
        movq %rax, -64(%rbp)
        movq -8(%rbp), %rax
        movq %rax, -72(%rbp)
L357:
        movq -64(%rbp), %rax
        pushq %rax
        movq -72(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L359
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
L358:
        movq -64(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -64(%rbp)
        jmp L357
L359:
L355:
L360:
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
        jz L362
        jmp L361
L362:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L366
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L366:
        testq %rax, %rax
        jz L364
        movq -48(%rbp), %rax
        pushq %rax
        movq -16(%rbp), %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -56(%rbp), %rax
        popq %rbx
        movb %al, (%rbx)
L364:
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -16(%rbp)
        jmp L360
L361:
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L369
        movq -16(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L369:
        testq %rax, %rax
        jz L367
        movq -48(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L370
        movq -48(%rbp), %rax
        pushq %rax
        call f_tm_take
        addq $8, %rsp
L370:
        movabsq $s_69, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L367:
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
        movabsq $s_70, %rax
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
        movabsq $s_71, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_72, %rax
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
        jz L372
        movabsq $s_73, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L372:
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
        jz L374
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
L374:
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L376
        movabsq $s_74, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L376:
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
L378:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L379
        movq $0, %rax
        movq %rax, -32(%rbp)
        movq $5, %rax
        movq %rax, -40(%rbp)
L380:
        movq -32(%rbp), %rax
        pushq %rax
        movq -40(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L382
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
L381:
        movq -32(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -32(%rbp)
        jmp L380
L382:
        movq -8(%rbp), %rax
        pushq %rax
        movq $40, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L378
L379:
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        movabsq $g_COUNT, %rbx
        movq %rax, (%rbx)
        movabsq $s_75, %rax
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
        jz L383
        movabsq $s_76, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L383:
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
        movabsq $s_77, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_tm_list
        movabsq $s_78, %rax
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
        movabsq $s_79, %rax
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
        movabsq $s_80, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_81, %rax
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
        jz L385
        movabsq $s_82, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L386
L385:
        movabsq $s_83, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L386:
        movabsq $s_84, %rax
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
        movabsq $s_85, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_86, %rax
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
        movabsq $s_87, %rax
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
        movabsq $s_88, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_89, %rax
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
f_circuits:
        pushq %rbp
        movq %rsp, %rbp
        subq $88, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L387
        movabsq $s_90, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L387:
        movabsq $s_91, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $7, %rax
        pushq %rax
        movq $8, %rax
        pushq %rax
        call f_vt_new
        addq $16, %rsp
        movq %rax, -8(%rbp)
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $5, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $6, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $7, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $5, %rax
        pushq %rax
        movq $6, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        call f_vt_list
        addq $8, %rsp
        movabsq $s_92, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_93, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $7, %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $12, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $10, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        movabsq $s_94, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_95, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $7, %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $7, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        call f_vt_new
        addq $16, %rsp
        movq %rax, -16(%rbp)
        movq -16(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $10, %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $6, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $10, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        movabsq $s_96, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -16(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_get
        addq $16, %rsp
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $7, %rax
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
        movq $7, %rax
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
        movq %rax, -32(%rbp)
        movq $7, %rax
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
        movq %rax, -40(%rbp)
        movq $0, %rax
        movq %rax, -48(%rbp)
        movq $8, %rax
        movq %rax, -80(%rbp)
L389:
        movq -48(%rbp), %rax
        pushq %rax
        movq -80(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L391
        movq -24(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $5, %rax
        popq %rbx
        imulq %rbx, %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        popq %rbx
        movq %rax, (%rbx)
        movq -32(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        pushq %rax
        movq $255, %rax
        pushq %rax
        movq -48(%rbp), %rax
        popq %rbx
        subq %rax, %rbx
        movq %rbx, %rax
        popq %rbx
        movq %rax, (%rbx)
L390:
        movq -48(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -48(%rbp)
        jmp L389
L391:
        movq $7, %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        call f_vt_new
        addq $16, %rsp
        movq %rax, -56(%rbp)
        movq -56(%rbp), %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -56(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq $13, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movq -56(%rbp), %rax
        pushq %rax
        movq $2, %rax
        pushq %rax
        movq -40(%rbp), %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        movq $0, %rax
        movq %rax, -64(%rbp)
        movq $0, %rax
        movq %rax, -48(%rbp)
        movq $8, %rax
        movq %rax, -88(%rbp)
L392:
        movq -48(%rbp), %rax
        pushq %rax
        movq -88(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L394
        movq -40(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -24(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        movq -32(%rbp), %rax
        pushq %rax
        movq -48(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        imulq %rbx, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        popq %rbx
        xorq %rbx, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L395
        movq -64(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -64(%rbp)
L395:
L393:
        movq -48(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -48(%rbp)
        jmp L392
L394:
        movabsq $s_97, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -64(%rbp), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_98, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -40(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_99, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -40(%rbp), %rax
        pushq %rax
        movq $56, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_22, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_100, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $9, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movabsq $s_101, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L397
        movabsq $s_102, %rax
        jmp L398
L397:
        movabsq $s_103, %rax
L398:
        pushq %rax
        call f_say
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $3, %rax
        pushq %rax
        movq $4, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movq $6, %rax
        pushq %rax
        call f_vt_set
        addq $40, %rsp
        movabsq $s_104, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L399
        movabsq $s_102, %rax
        jmp L400
L399:
        movabsq $s_103, %rax
L400:
        pushq %rax
        call f_say
        addq $8, %rsp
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
        movq %rax, -72(%rbp)
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        movq -72(%rbp), %rax
        pushq %rax
        call f_vt_put
        addq $24, %rsp
        movabsq $s_105, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -56(%rbp), %rax
        pushq %rax
        movq $1, %rax
        pushq %rax
        call f_vt_run
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L401
        movabsq $s_102, %rax
        jmp L402
L401:
        movabsq $s_103, %rax
L402:
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $7, %rax
        pushq %rax
        call f_tm_leave
        addq $8, %rsp
        movq $8, %rax
        pushq %rax
        call f_tm_leave
        addq $8, %rsp
        movabsq $s_106, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_107, %rax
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
L403:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L405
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
        movabsq $s_40, %rax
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
L404:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L403
L405:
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
        movabsq $s_108, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $0, %rax
        movq %rax, -8(%rbp)
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        movq %rax, -24(%rbp)
L406:
        movq -8(%rbp), %rax
        pushq %rax
        movq -24(%rbp), %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L408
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
        jz L411
        movq -16(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        movabsq $s_109, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L411:
        testq %rax, %rax
        jz L409
        movabsq $s_40, %rax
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
        movabsq $s_110, %rax
        pushq %rax
        call f_run
        addq $16, %rsp
L409:
L407:
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L406
L408:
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
L412:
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
        jz L414
        jmp L412
L414:
        movq -16(%rbp), %rax
        pushq %rax
        movq $13, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L416
        jmp L413
L416:
        movq -16(%rbp), %rax
        pushq %rax
        movq $8, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jnz L420
        movq -16(%rbp), %rax
        pushq %rax
        movq $127, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
L420:
        testq %rax, %rax
        jz L418
        movq -8(%rbp), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setg %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L421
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
L421:
        jmp L412
L418:
        movq -16(%rbp), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setge %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L425
        movq -8(%rbp), %rax
        pushq %rax
        movq $78, %rax
        popq %rbx
        cmpq %rax, %rbx
        setl %al
        movzbq %al, %rax
L425:
        testq %rax, %rax
        jz L423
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
L423:
        jmp L412
L413:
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
L426:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L428
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L428:
        testq %rax, %rax
        jz L427
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L426
L427:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L429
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
L431:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L432
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L431
L432:
L429:
        movabsq $b_LINE, %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L433
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L433:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_111, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L435
        movabsq $s_112, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_113, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_114, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_115, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_116, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_117, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_118, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_119, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_120, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_121, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_122, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_123, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_124, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L435:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_125, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L437
        call f_listing
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L437:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_126, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L439
        call f_selftest
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L439:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_127, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L441
        movq $0, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L441:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_128, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L443
        call f_room
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L443:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_129, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L445
        call f_load
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L445:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_130, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L447
        movq -8(%rbp), %rax
        pushq %rax
        call f_drop
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L447:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_131, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L449
        call f_tm_list
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L449:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_132, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L451
        call f_tm_check
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_107, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L451:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_133, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L453
        call f_trial
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L453:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_134, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L455
        call f_circuits
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L455:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_135, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jnz L459
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_136, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
L459:
        testq %rax, %rax
        jz L457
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
        jz L460
        movabsq $s_73, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L461
L460:
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_136, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L462
        movabsq $s_137, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movq -24(%rbp), %rax
        movq (%rax), %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_138, %rax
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
        movabsq $s_139, %rax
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
        jmp L463
L462:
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
        jz L464
        movabsq $s_140, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        jmp L465
L464:
        movq -24(%rbp), %rax
        pushq %rax
        movq $24, %rax
        popq %rbx
        addq %rbx, %rax
        movq (%rax), %rax
        pushq %rax
        call f_say
        addq $8, %rsp
L465:
L463:
L461:
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L457:
        movabsq $b_LINE, %rax
        movq %rax, -16(%rbp)
        movabsq $b_LINE, %rax
        pushq %rax
        movabsq $s_141, %rax
        pushq %rax
        call f_same
        addq $16, %rsp
        testq %rax, %rax
        jz L466
        movq -8(%rbp), %rax
        movq %rax, -16(%rbp)
L468:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $0, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L470
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        setne %al
        movzbq %al, %rax
L470:
        testq %rax, %rax
        jz L469
        movq -8(%rbp), %rax
        pushq %rax
        movq $1, %rax
        popq %rbx
        addq %rbx, %rax
        movq %rax, -8(%rbp)
        jmp L468
L469:
        movq -8(%rbp), %rax
        movzbq (%rax), %rax
        pushq %rax
        movq $32, %rax
        popq %rbx
        cmpq %rax, %rbx
        sete %al
        movzbq %al, %rax
        testq %rax, %rax
        jz L471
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
L471:
L466:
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
        jz L473
        movabsq $s_142, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movq $1, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
L473:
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
        movabsq $s_143, %rax
        pushq %rax
        movabsq $s_144, %rax
        pushq %rax
        movabsq $s_145, %rax
        pushq %rax
        movabsq $s_146, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_147, %rax
        pushq %rax
        movabsq $s_144, %rax
        pushq %rax
        movabsq $s_148, %rax
        pushq %rax
        movabsq $s_149, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_150, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_152, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hello, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_153, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_154, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_primes, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_155, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_156, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_fib, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_157, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_158, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_total, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_159, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_160, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_hanoi, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_161, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_162, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_sort, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_163, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_164, %rax
        pushq %rax
        movq $0, %rax
        pushq %rax
        movabsq $f_bits, %rax
        pushq %rax
        call f_put
        addq $40, %rsp
        movabsq $s_109, %rax
        pushq %rax
        movabsq $s_151, %rax
        pushq %rax
        movabsq $s_165, %rax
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
        movabsq $s_166, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $s_0, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_167, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_COUNT, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_168, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        movabsq $s_169, %rax
        pushq %rax
        call f_puts
        addq $8, %rsp
        movabsq $g_TM_BYTES, %rbx
        movq (%rbx), %rax
        pushq %rax
        call f_putn
        addq $8, %rsp
        movabsq $s_170, %rax
        pushq %rax
        call f_say
        addq $8, %rsp
        call f_selftest
L475:
        movabsq $s_171, %rax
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
        jz L477
        jmp L476
L477:
        jmp L475
L476:
        movabsq $s_172, %rax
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
        .ascii "constant"
        .byte 0
s_25:
        .ascii "input"
        .byte 0
s_26:
        .ascii "and"
        .byte 0
s_27:
        .ascii "or"
        .byte 0
s_28:
        .ascii "xor"
        .byte 0
s_29:
        .ascii "not"
        .byte 0
s_30:
        .ascii "add"
        .byte 0
s_31:
        .ascii "sub"
        .byte 0
s_32:
        .ascii "less"
        .byte 0
s_33:
        .ascii "choose"
        .byte 0
s_34:
        .ascii "latch"
        .byte 0
s_35:
        .ascii "row and"
        .byte 0
s_36:
        .ascii "row or"
        .byte 0
s_37:
        .ascii "row xor"
        .byte 0
s_38:
        .ascii "row not"
        .byte 0
s_39:
        .ascii "?"
        .byte 0
s_40:
        .ascii "  "
        .byte 0
s_41:
        .ascii " of "
        .byte 0
s_42:
        .ascii " and "
        .byte 0
s_43:
        .ascii " = "
        .byte 0
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."
        .byte 0
s_45:
        .ascii "Hello from an object of NinuxOS on "
        .byte 0
s_46:
        .ascii "Primes below 100:"
        .byte 0
s_47:
        .ascii "Fibonacci:"
        .byte 0
s_48:
        .ascii "1 + 2 + ... + 100 = "
        .byte 0
s_49:
        .ascii "Ten discs of Hanoi moved in "
        .byte 0
s_50:
        .ascii " moves."
        .byte 0
s_51:
        .ascii "functional objects"
        .byte 0
s_52:
        .ascii "Its letters in order: ["
        .byte 0
s_53:
        .ascii "]"
        .byte 0
s_54:
        .ascii "A word of this machine: "
        .byte 0
s_55:
        .ascii " bits. 7 * -6 = "
        .byte 0
s_56:
        .ascii ", 1 << 12 = "
        .byte 0
s_57:
        .ascii ", 30000 >> 3 = "
        .byte 0
s_58:
        .ascii ", 30000 // 7 = "
        .byte 0
s_59:
        .ascii ", 30000 % 7 = "
        .byte 0
s_60:
        .ascii ", 12 ^ 7 = "
        .byte 0
s_61:
        .ascii ", ~12 = "
        .byte 0
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."
        .byte 0
s_63:
        .ascii "Trainman has no bank to give now."
        .byte 0
s_64:
        .ascii "An object that comes now is to lie at "
        .byte 0
s_65:
        .ascii "; "
        .byte 0
s_66:
        .ascii " bytes are free."
        .byte 0
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."
        .byte 0
s_68:
        .ascii "That was too short to be an object."
        .byte 0
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."
        .byte 0
s_70:
        .ascii "Taken into the cabinet: "
        .byte 0
s_71:
        .ascii ", "
        .byte 0
s_72:
        .ascii " bytes."
        .byte 0
s_73:
        .ascii "No such object in the cabinet."
        .byte 0
s_74:
        .ascii "That object is part of the seed itself: it does not leave."
        .byte 0
s_75:
        .ascii "Gone from the cabinet; its bank is nobody"
        .byte 39
        .ascii "s again."
        .byte 0
s_76:
        .ascii "Trainman has no memory to give on this machine."
        .byte 0
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."
        .byte 0
s_78:
        .ascii "An address inside the second is owner "
        .byte 0
s_79:
        .byte 39
        .ascii "s. The third is handed over: now owner "
        .byte 0
s_80:
        .byte 39
        .ascii "s."
        .byte 0
s_81:
        .ascii "Owner 7 asks for all there is: "
        .byte 0
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."
        .byte 0
s_83:
        .ascii "GIVEN - that is wrong."
        .byte 0
s_84:
        .ascii "The call of owner 7 ends: "
        .byte 0
s_85:
        .ascii " bank comes back."
        .byte 0
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"
        .byte 0
s_87:
        .ascii " faults found."
        .byte 0
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "
        .byte 0
s_89:
        .ascii " faults. The row now:"
        .byte 0
s_90:
        .ascii "Vatman has no memory to drive in on this machine."
        .byte 0
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"
        .byte 0
s_92:
        .ascii "1 + 1 + 1: sum "
        .byte 0
s_93:
        .ascii ", carry "
        .byte 0
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "
        .byte 0
s_95:
        .ascii ", carries "
        .byte 0
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "
        .byte 0
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "
        .byte 0
s_98:
        .ascii " of 8 words right; the first is "
        .byte 0
s_99:
        .ascii ", the last "
        .byte 0
s_100:
        .ascii "Three circuits that must not run:"
        .byte 0
s_101:
        .ascii "  a link that points past the row: "
        .byte 0
s_102:
        .ascii "refused."
        .byte 0
s_103:
        .ascii "DRIVEN - that is wrong."
        .byte 0
s_104:
        .ascii "  a loop that goes through no latch: "
        .byte 0
s_105:
        .ascii "  a row that is another owner"
        .byte 39
        .ascii "s bank: "
        .byte 0
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "
        .byte 0
s_107:
        .ascii " faults in the row of banks."
        .byte 0
s_108:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_109:
        .ascii "echo"
        .byte 0
s_110:
        .byte 0
s_111:
        .ascii "help"
        .byte 0
s_112:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_114:
        .ascii "meta NAME       its META"
        .byte 0
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_116:
        .ascii "selftest        every program called"
        .byte 0
s_117:
        .ascii "room            where an object that comes later is to lie"
        .byte 0
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"
        .byte 0
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"
        .byte 0
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"
        .byte 0
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"
        .byte 0
s_122:
        .ascii "trainman        the conductor tried"
        .byte 0
s_123:
        .ascii "vatman          the driver of circuits in memory tried"
        .byte 0
s_124:
        .ascii "off             the machine stops"
        .byte 0
s_125:
        .ascii "list"
        .byte 0
s_126:
        .ascii "selftest"
        .byte 0
s_127:
        .ascii "off"
        .byte 0
s_128:
        .ascii "room"
        .byte 0
s_129:
        .ascii "load"
        .byte 0
s_130:
        .ascii "drop"
        .byte 0
s_131:
        .ascii "banks"
        .byte 0
s_132:
        .ascii "check"
        .byte 0
s_133:
        .ascii "trainman"
        .byte 0
s_134:
        .ascii "vatman"
        .byte 0
s_135:
        .ascii "show"
        .byte 0
s_136:
        .ascii "meta"
        .byte 0
s_137:
        .ascii "name:"
        .byte 0
s_138:
        .ascii "  type:"
        .byte 0
s_139:
        .ascii "  what:"
        .byte 0
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_141:
        .ascii "run"
        .byte 0
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_143:
        .ascii "readme"
        .byte 0
s_144:
        .ascii "text"
        .byte 0
s_145:
        .ascii "what this is"
        .byte 0
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_147:
        .ascii "rules"
        .byte 0
s_148:
        .ascii "the rules of the system"
        .byte 0
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_150:
        .ascii "hello"
        .byte 0
s_151:
        .ascii "app"
        .byte 0
s_152:
        .ascii "a greeting"
        .byte 0
s_153:
        .ascii "primes"
        .byte 0
s_154:
        .ascii "the primes below 100"
        .byte 0
s_155:
        .ascii "fib"
        .byte 0
s_156:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_157:
        .ascii "total"
        .byte 0
s_158:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_159:
        .ascii "hanoi"
        .byte 0
s_160:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_161:
        .ascii "sort"
        .byte 0
s_162:
        .ascii "the letters of a text put in order"
        .byte 0
s_163:
        .ascii "bits"
        .byte 0
s_164:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_165:
        .ascii "what was typed, said back"
        .byte 0
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_167:
        .ascii "Cabinet: "
        .byte 0
s_168:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_169:
        .ascii "Trainman holds "
        .byte 0
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."
        .byte 0
s_171:
        .ascii "ninux> "
        .byte 0
s_172:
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
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top:
bss_end:
