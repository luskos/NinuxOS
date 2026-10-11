# Seed.asmo for x86-32
# written by py2asm for many machines (pyton/py2many.py) for GNU as, AT&T syntax; to be linked with -Ttext=0x100000 and written out as a flat binary

.code32
.text
.globl boot

mb_header:
        .long 0x1BADB002, 0x10000, 0xE4514FFE, mb_header, mb_header, load_end, bss_end, boot
boot:
        movl $boot_stack_top, %esp
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        movl %eax, %ecx
rt_putc_wait:
        movl $0x3FD, %edx
        inb %dx, %al
        testb $32, %al
        jz rt_putc_wait
        movl %ecx, %eax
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
        movzbl %al, %eax
        ret
rt_getc_none:
        movl $-1, %eax
        ret
f___start:
        pushl %ebp
        movl %esp, %ebp
        call f_main
        jmp halted
f_puts:
        pushl %ebp
        movl %esp, %ebp
L1:
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L2
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        call rt_putc
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, 8(%ebp)
        jmp L1
L2:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_nl:
        pushl %ebp
        movl %esp, %ebp
        movl $13, %eax
        call rt_putc
        movl $10, %eax
        call rt_putc
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_say:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        call f_nl
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_putn:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L3
        movl $45, %eax
        call rt_putc
        movl 8(%ebp), %eax
        negl %eax
        movl %eax, 8(%ebp)
L3:
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L5
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        pushl %eax
        call f_putn
        addl $4, %esp
L5:
        movl $48, %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        movl %edx, %eax
        popl %ebx
        addl %ebx, %eax
        call rt_putc
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_same:
        pushl %ebp
        movl %esp, %ebp
L7:
        movl 12(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L9
        movl 12(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L9:
        testl %eax, %eax
        jz L8
        movl 12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, 12(%ebp)
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, 8(%ebp)
        jmp L7
L8:
        movl 12(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_length:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
L10:
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L11
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L10
L11:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_pad:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl 12(%ebp), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl 12(%ebp), %eax
        pushl %eax
        call f_length
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl 8(%ebp), %eax
        movl %eax, -8(%ebp)
L12:
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L14
        movl $32, %eax
        call rt_putc
L13:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L12
L14:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_put:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L15
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L15:
        movl $b_CAB, %eax
        pushl %eax
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $5, %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl 24(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 16(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 12(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl $g_COUNT, %ebx
        movl %eax, (%ebx)
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_find:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L17:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L19
        movl $b_CAB, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $5, %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        movl -8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L20
        movl -8(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
L20:
L18:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L17
L19:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_run:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl 12(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L22
        movl 12(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_1, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L22:
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        call *%eax
        addl $4, %esp
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_hello:
        pushl %ebp
        movl %esp, %ebp
        movl $s_2, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_0, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_3, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_primes:
        pushl %ebp
        movl %esp, %ebp
        subl $16, %esp
        movl $s_4, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $2, %eax
        movl %eax, -4(%ebp)
        movl $100, %eax
        movl %eax, -16(%ebp)
L24:
        movl -4(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L26
        movl $2, %eax
        movl %eax, -8(%ebp)
        movl $1, %eax
        movl %eax, -12(%ebp)
L27:
        movl -8(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L28
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        movl %edx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L29
        movl $0, %eax
        movl %eax, -12(%ebp)
        jmp L28
L29:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L27
L28:
        movl -12(%ebp), %eax
        testl %eax, %eax
        jz L31
        movl $32, %eax
        call rt_putc
        movl -4(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
L31:
L25:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L24
L26:
        call f_nl
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_fib:
        pushl %ebp
        movl %esp, %ebp
        subl $20, %esp
        movl $s_5, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $1, %eax
        movl %eax, -8(%ebp)
        movl $0, %eax
        movl %eax, -12(%ebp)
        movl $23, %eax
        movl %eax, -20(%ebp)
L33:
        movl -12(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L35
        movl $32, %eax
        call rt_putc
        movl -8(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -16(%ebp)
        movl -8(%ebp), %eax
        movl %eax, -4(%ebp)
        movl -16(%ebp), %eax
        movl %eax, -8(%ebp)
L34:
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L33
L35:
        call f_nl
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_total:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $1, %eax
        movl %eax, -8(%ebp)
        movl $101, %eax
        movl %eax, -12(%ebp)
L36:
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L38
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
L37:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L36
L38:
        movl $s_6, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        call f_nl
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_move:
        pushl %ebp
        movl %esp, %ebp
        movl 20(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L39
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L39:
        movl 20(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl 16(%ebp), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl 12(%ebp), %eax
        pushl %eax
        call f_move
        addl $16, %esp
        movl $g_MOVES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl $g_MOVES, %ebx
        movl %eax, (%ebx)
        movl 20(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl 12(%ebp), %eax
        pushl %eax
        movl 16(%ebp), %eax
        pushl %eax
        call f_move
        addl $16, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_hanoi:
        pushl %ebp
        movl %esp, %ebp
        movl $0, %eax
        movl $g_MOVES, %ebx
        movl %eax, (%ebx)
        movl $10, %eax
        pushl %eax
        movl $1, %eax
        pushl %eax
        movl $3, %eax
        pushl %eax
        movl $2, %eax
        pushl %eax
        call f_move
        addl $16, %esp
        movl $s_7, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $g_MOVES, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_8, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_sort:
        pushl %ebp
        movl %esp, %ebp
        subl $28, %esp
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L41
        movl $s_9, %eax
        movl %eax, 8(%ebp)
L41:
        movl 8(%ebp), %eax
        pushl %eax
        call f_length
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $31, %eax
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L43
        movl $31, %eax
        movl %eax, -4(%ebp)
L43:
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
        movl %eax, -20(%ebp)
L45:
        movl -8(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L47
        movl $b_WORK, %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        popl %ebx
        movb %al, (%ebx)
L46:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L45
L47:
        movl $b_WORK, %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
        movl %eax, -24(%ebp)
L48:
        movl -8(%ebp), %eax
        pushl %eax
        movl -24(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L50
        movl $0, %eax
        movl %eax, -12(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -28(%ebp)
L51:
        movl -12(%ebp), %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L53
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L54
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        movl %eax, -16(%ebp)
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        popl %ebx
        movb %al, (%ebx)
        movl $b_WORK, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
L54:
L52:
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L51
L53:
L49:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L48
L50:
        movl $s_10, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $b_WORK, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_11, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_bits:
        pushl %ebp
        movl %esp, %ebp
        subl $16, %esp
        movl $7, %eax
        movl %eax, -4(%ebp)
        movl $-6, %eax
        movl %eax, -8(%ebp)
        movl $12, %eax
        movl %eax, -12(%ebp)
        movl $0x7530, %eax
        movl %eax, -16(%ebp)
        movl $s_12, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $32, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_13, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_14, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $1, %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        movl %eax, %ecx
        movl %ebx, %eax
        shll %cl, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_15, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -16(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        pushl %eax
        movl $9, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        popl %ebx
        movl %eax, %ecx
        movl %ebx, %eax
        sarl %cl, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_16, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -16(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_17, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -16(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        movl %edx, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_18, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        xorl %ebx, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_19, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        notl %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_3, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_echo:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_free_place:
        pushl %ebp
        movl %esp, %ebp
        movl $b_SLOTS, %eax
        pushl %eax
        movl $g_USED, %ebx
        movl (%ebx), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $15, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $-16, %eax
        popl %ebx
        andl %ebx, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_room:
        pushl %ebp
        movl %esp, %ebp
        movl $0x40000, %eax
        pushl %eax
        movl $0x100, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L56
        movl $s_20, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L56:
        movl $s_21, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        call f_free_place
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_22, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $b_SLOTS, %eax
        pushl %eax
        movl $0x40000, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        call f_free_place
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_23, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_hexin:
        pushl %ebp
        movl %esp, %ebp
        subl $16, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $0, %eax
        movl %eax, -8(%ebp)
L58:
        movl -8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L59
        call rt_getc
        movl %eax, -12(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L60
        jmp L58
L60:
        movl $-1, %eax
        movl %eax, -16(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl $48, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L64
        movl -12(%ebp), %eax
        pushl %eax
        movl $57, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L64:
        testl %eax, %eax
        jz L62
        movl -12(%ebp), %eax
        pushl %eax
        movl $48, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L63
L62:
        movl -12(%ebp), %eax
        pushl %eax
        movl $97, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L67
        movl -12(%ebp), %eax
        pushl %eax
        movl $102, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L67:
        testl %eax, %eax
        jz L65
        movl -12(%ebp), %eax
        pushl %eax
        movl $87, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L66
L65:
        movl -12(%ebp), %eax
        pushl %eax
        movl $65, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L70
        movl -12(%ebp), %eax
        pushl %eax
        movl $70, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L70:
        testl %eax, %eax
        jz L68
        movl -12(%ebp), %eax
        pushl %eax
        movl $55, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L69
L68:
        movl -12(%ebp), %eax
        pushl %eax
        movl $46, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L71
        movl $-1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L71:
L69:
L66:
L63:
        movl -16(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L73
        movl -4(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
L73:
        jmp L58
L59:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_load:
        pushl %ebp
        movl %esp, %ebp
        subl $28, %esp
        movl $0x40000, %eax
        pushl %eax
        movl $0x100, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L75
        call f_room
        movl %ebp, %esp
        popl %ebp
        ret
L75:
        call f_free_place
        movl %eax, -4(%ebp)
        movl $40, %eax
        movl %eax, -8(%ebp)
        movl $s_24, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %eax, -12(%ebp)
L77:
        movl -12(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L78
        call f_hexin
        movl %eax, -28(%ebp)
        movl -28(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L79
        movl $s_25, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L79:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L77
L78:
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -16(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -20(%ebp)
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $79, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L81
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $77, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L81
        movl -4(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $83, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L81
        movl -4(%ebp), %eax
        pushl %eax
        movl $3, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $65, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L81
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L81:
        movl %eax, -24(%ebp)
        movl -24(%ebp), %eax
        testl %eax, %eax
        jz L82
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L82
        movl -16(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L82
        movl -20(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L82
        movl -20(%ebp), %eax
        pushl %eax
        movl $b_SLOTS, %eax
        pushl %eax
        movl $0x40000, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L82
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L82:
        movl %eax, -24(%ebp)
L83:
        call f_hexin
        movl %eax, -28(%ebp)
        movl -28(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L85
        jmp L84
L85:
        movl -24(%ebp), %eax
        testl %eax, %eax
        jz L89
        movl -12(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L89:
        testl %eax, %eax
        jz L87
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
L87:
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L83
L84:
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L92
        movl -12(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L92:
        testl %eax, %eax
        jz L90
        movl $s_26, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L90:
L93:
        movl -12(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L94
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L93
L94:
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $24, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $28, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $b_SLOTS, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl $g_USED, %ebx
        movl %eax, (%ebx)
        movl $s_27, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_28, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -16(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_29, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_listing:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L95:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L97
        movl $b_CAB, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $5, %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        movl $s_30, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $10, %eax
        pushl %eax
        call f_pad
        addl $8, %esp
        movl -8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $6, %eax
        pushl %eax
        call f_pad
        addl $8, %esp
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_say
        addl $4, %esp
L96:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L95
L97:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_selftest:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $s_31, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L98:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L100
        movl $b_CAB, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $5, %eax
        popl %ebx
        imull %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        movl -8(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L103
        movl -8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $s_32, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L103:
        testl %eax, %eax
        jz L101
        movl $s_30, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $8, %eax
        pushl %eax
        call f_pad
        addl $8, %esp
        movl -8(%ebp), %eax
        pushl %eax
        movl $s_33, %eax
        pushl %eax
        call f_run
        addl $8, %esp
L101:
L99:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L98
L100:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_readline:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
L104:
        call rt_getc
        movl %eax, -8(%ebp)
        movl -8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L106
        jmp L104
L106:
        movl -8(%ebp), %eax
        pushl %eax
        movl $13, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L108
        jmp L105
L108:
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L112
        movl -8(%ebp), %eax
        pushl %eax
        movl $127, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L112:
        testl %eax, %eax
        jz L110
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L113
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -4(%ebp)
        movl $8, %eax
        call rt_putc
        movl $32, %eax
        call rt_putc
        movl $8, %eax
        call rt_putc
L113:
        jmp L104
L110:
        movl -8(%ebp), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L117
        movl -4(%ebp), %eax
        pushl %eax
        movl $78, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L117:
        testl %eax, %eax
        jz L115
        movl $b_LINE, %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl -8(%ebp), %eax
        call rt_putc
L115:
        jmp L104
L105:
        movl $b_LINE, %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        call f_nl
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_command:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $b_LINE, %eax
        movl %eax, -4(%ebp)
L118:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L120
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L120:
        testl %eax, %eax
        jz L119
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L118
L119:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L121
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
L123:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L124
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L123
L124:
L121:
        movl $b_LINE, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L125
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L125:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_34, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L127
        movl $s_35, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_36, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_37, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_38, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_39, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_40, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_41, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_42, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L127:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_43, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L129
        call f_listing
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L129:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_44, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L131
        call f_selftest
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L131:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_45, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L133
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L133:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_46, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L135
        call f_room
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L135:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_47, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L137
        call f_load
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L137:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_48, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jnz L141
        movl $b_LINE, %eax
        pushl %eax
        movl $s_49, %eax
        pushl %eax
        call f_same
        addl $8, %esp
L141:
        testl %eax, %eax
        jz L139
        movl -4(%ebp), %eax
        pushl %eax
        call f_find
        addl $4, %esp
        movl %eax, -12(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L142
        movl $s_50, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L143
L142:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_49, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L144
        movl $s_51, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_52, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_53, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L145
L144:
        movl -12(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L146
        movl $s_54, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L147
L146:
        movl -12(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_say
        addl $4, %esp
L147:
L145:
L143:
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L139:
        movl $b_LINE, %eax
        movl %eax, -8(%ebp)
        movl $b_LINE, %eax
        pushl %eax
        movl $s_55, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L148
        movl -4(%ebp), %eax
        movl %eax, -8(%ebp)
L150:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L152
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L152:
        testl %eax, %eax
        jz L151
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L150
L151:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L153
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
L153:
L148:
        movl -8(%ebp), %eax
        pushl %eax
        call f_find
        addl $4, %esp
        movl %eax, -12(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L155
        movl $s_56, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L155:
        movl -12(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        call f_run
        addl $8, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_main:
        pushl %ebp
        movl %esp, %ebp
        movl $s_57, %eax
        pushl %eax
        movl $s_58, %eax
        pushl %eax
        movl $s_59, %eax
        pushl %eax
        movl $s_60, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_61, %eax
        pushl %eax
        movl $s_58, %eax
        pushl %eax
        movl $s_62, %eax
        pushl %eax
        movl $s_63, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_64, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_66, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_hello, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_67, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_68, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_primes, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_69, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_70, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_fib, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_71, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_72, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_total, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_73, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_74, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_hanoi, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_75, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_76, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_sort, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_77, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_78, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_bits, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_32, %eax
        pushl %eax
        movl $s_65, %eax
        pushl %eax
        movl $s_79, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_echo, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        call f_nl
        movl $s_80, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_0, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_81, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_82, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        call f_selftest
L157:
        movl $s_83, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        call f_readline
        call f_command
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L159
        jmp L158
L159:
        jmp L157
L158:
        movl $s_84, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp halted
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
s_0:
        .ascii "x86-32"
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
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 4
g_MOVES: .skip 4
g_USED: .skip 4
boot_stack: .skip 65536
boot_stack_top:
bss_end:
