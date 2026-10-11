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
        movl $2, %eax
        movl $g_OWNER, %ebx
        movl %eax, (%ebx)
        call f_main
        jmp halted
f_tm_puts:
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
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_putn:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L3
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        pushl %eax
        call f_tm_putn
        addl $4, %esp
L3:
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
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_nl:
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
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_head:
        pushl %ebp
        movl %esp, %ebp
        movl $32, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_seal:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        xorl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        xorl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        xorl %ebx, %eax
        pushl %eax
        movl $0x5B4E, %eax
        popl %ebx
        xorl %ebx, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_write:
        pushl %ebp
        movl %esp, %ebp
        movl 24(%ebp), %eax
        pushl %eax
        movl $0x5B4E, %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 16(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 12(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 24(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $0x5D4E, %eax
        popl %ebx
        movl %eax, (%ebx)
        movl 24(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_fill:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl 12(%ebp), %eax
        movl %eax, -8(%ebp)
L5:
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L7
        movl 16(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
L6:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L5
L7:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_start:
        pushl %ebp
        movl %esp, %ebp
        movl 12(%ebp), %eax
        pushl %eax
        movl $15, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $-16, %eax
        popl %ebx
        andl %ebx, %eax
        movl $g_TM_FROM, %ebx
        movl %eax, (%ebx)
        movl 8(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $-16, %eax
        popl %ebx
        andl %ebx, %eax
        movl $g_TM_BYTES, %ebx
        movl %eax, (%ebx)
        movl $0, %eax
        movl $g_TM_FAULTS, %ebx
        movl %eax, (%ebx)
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0x100, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L8
        movl $0, %eax
        movl $g_TM_BYTES, %ebx
        movl %eax, (%ebx)
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L8:
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $229, %eax
        pushl %eax
        call f_tm_fill
        addl $12, %esp
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_write
        addl $20, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_inside:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_head
        popl %ebx
        addl %ebx, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_holds:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_head
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_sound:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl 8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -4(%ebp)
        movl 8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $0x5B4E, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L12
        movl 8(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L12:
        testl %eax, %eax
        jz L10
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L10:
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_head
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L15
        movl -4(%ebp), %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
L15:
        testl %eax, %eax
        jz L13
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L13:
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L16
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0x5D4E, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L16:
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_next:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_sound
        addl $4, %esp
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L19
        movl 8(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L19:
        testl %eax, %eax
        jz L17
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L17:
        movl 8(%ebp), %eax
        pushl %eax
        movl 8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, 8(%ebp)
        movl 8(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L20
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L20:
        movl 8(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_find:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L22
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L22:
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -4(%ebp)
L24:
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L25
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L28
        movl 8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L28:
        testl %eax, %eax
        jz L26
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
L26:
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -4(%ebp)
        jmp L24
L25:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_free:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -8(%ebp)
L29:
        movl -8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L31
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L31:
        testl %eax, %eax
        jz L30
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L32
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_holds
        addl $4, %esp
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
L32:
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -8(%ebp)
        jmp L29
L30:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_largest:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -8(%ebp)
L34:
        movl -8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L36
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L36:
        testl %eax, %eax
        jz L35
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L39
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L40
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_holds
        addl $4, %esp
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_holds
        addl $4, %esp
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
L40:
L39:
        testl %eax, %eax
        jz L37
        movl -8(%ebp), %eax
        movl %eax, -4(%ebp)
L37:
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -8(%ebp)
        jmp L34
L35:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_may:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        call f_tm_free
        movl %eax, -4(%ebp)
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L41
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
L41:
        movl -4(%ebp), %eax
        pushl %eax
        movl $0x1000, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L43
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L43:
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        xchgl %ebx, %eax
        cltd
        idivl %ebx
        pushl %eax
        movl $3, %eax
        popl %ebx
        imull %ebx, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_give:
        pushl %ebp
        movl %esp, %ebp
        subl $32, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L47
        movl 20(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L47
        movl 24(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L47
        movl 20(%ebp), %eax
        pushl %eax
        movl 24(%ebp), %eax
        pushl %eax
        call f_tm_may
        addl $4, %esp
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
L47:
        testl %eax, %eax
        jz L45
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L45:
        call f_tm_head
        pushl %eax
        movl 20(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $8, %eax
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
        movl %eax, -4(%ebp)
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -8(%ebp)
L48:
        movl -8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L49
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L52
        movl -8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L52
        movl 8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L53
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L53:
L52:
        testl %eax, %eax
        jz L50
        jmp L49
L50:
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -8(%ebp)
        jmp L48
L49:
        movl -8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L54
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L54:
        movl -8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -12(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        call f_tm_head
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L56
        movl -12(%ebp), %eax
        movl %eax, -4(%ebp)
L56:
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        movl %eax, -16(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_head
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -20(%ebp)
        movl $0, %eax
        movl %eax, -24(%ebp)
        movl $0, %eax
        movl %eax, -28(%ebp)
        movl -20(%ebp), %eax
        movl %eax, -32(%ebp)
L58:
        movl -28(%ebp), %eax
        pushl %eax
        movl -32(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L60
        movl -16(%ebp), %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $229, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L61
        movl $1, %eax
        movl %eax, -24(%ebp)
L61:
L59:
        movl -28(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -28(%ebp)
        jmp L58
L60:
        movl -24(%ebp), %eax
        testl %eax, %eax
        jz L63
        movl $g_TM_FAULTS, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl $g_TM_FAULTS, %ebx
        movl %eax, (%ebx)
        movl $s_1, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
L63:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L65
        movl -8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -12(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_write
        addl $20, %esp
L65:
        movl -8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl 24(%ebp), %eax
        pushl %eax
        movl 16(%ebp), %eax
        pushl %eax
        movl 12(%ebp), %eax
        pushl %eax
        call f_tm_write
        addl $20, %esp
        movl -16(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_head
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_fill
        addl $12, %esp
        movl -16(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_take:
        pushl %ebp
        movl %esp, %ebp
        subl $20, %esp
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_find
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L69
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L69
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L69:
        testl %eax, %eax
        jz L67
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L67:
        movl -4(%ebp), %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -12(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -16(%ebp)
        movl -16(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L72
        movl -16(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L72
        movl -16(%ebp), %eax
        pushl %eax
        call f_tm_sound
        addl $4, %esp
L72:
        testl %eax, %eax
        jz L70
        movl -12(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
L70:
        movl -4(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L75
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0x5D4E, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L75:
        testl %eax, %eax
        jz L73
        movl -4(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -20(%ebp)
        movl -20(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L78
        movl -20(%ebp), %eax
        pushl %eax
        call f_tm_sound
        addl $4, %esp
        testl %eax, %eax
        jz L78
        movl -20(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L78:
        testl %eax, %eax
        jz L76
        movl -20(%ebp), %eax
        movl %eax, -8(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
L76:
L73:
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        pushl %eax
        movl $229, %eax
        pushl %eax
        call f_tm_fill
        addl $12, %esp
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_write
        addl $20, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_hand:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl 12(%ebp), %eax
        pushl %eax
        call f_tm_find
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L81
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        movl 12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L81
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jnz L81
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L81:
        testl %eax, %eax
        jz L79
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L79:
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        movl %eax, (%ebx)
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_lock:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_find
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L84
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L84
        movl -4(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L84:
        testl %eax, %eax
        jz L82
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L82:
        movl -4(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $3, %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -4(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        movl %eax, (%ebx)
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_whose:
        pushl %ebp
        movl %esp, %ebp
        subl $4, %esp
        movl 8(%ebp), %eax
        pushl %eax
        call f_tm_find
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L85
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L85:
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_off:
        pushl %ebp
        movl %esp, %ebp
        subl $12, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $1, %eax
        movl %eax, -8(%ebp)
L87:
        movl -8(%ebp), %eax
        testl %eax, %eax
        jz L89
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L89:
        testl %eax, %eax
        jz L88
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L90:
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L91
        movl -12(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl 12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L94
        movl 8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L95
        movl -12(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L95:
L94:
        testl %eax, %eax
        jz L92
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        call f_tm_take
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl $1, %eax
        movl %eax, -8(%ebp)
        jmp L91
L92:
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -12(%ebp)
        jmp L90
L91:
        jmp L87
L88:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_leave:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L96
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L96:
        movl 8(%ebp), %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_off
        addl $8, %esp
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_end_call:
        pushl %ebp
        movl %esp, %ebp
        movl 8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L98
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L98:
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        pushl %eax
        call f_tm_off
        addl $8, %esp
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_list:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L100
        movl $s_2, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L100:
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -4(%ebp)
L102:
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L103
        movl $s_3, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl $s_4, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl $s_5, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L104
        movl $s_6, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        jmp L105
L104:
        movl $s_7, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -8(%ebp)
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L106
        movl $s_8, %eax
        jmp L107
L106:
        movl -8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L108
        movl $s_9, %eax
        jmp L109
L108:
        movl -8(%ebp), %eax
        pushl %eax
        movl $3, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L110
        movl $s_10, %eax
        jmp L111
L110:
        movl $s_11, %eax
L111:
L109:
L107:
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -8(%ebp)
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L112
        movl $s_12, %eax
        jmp L113
L112:
        movl -8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L114
        movl $s_13, %eax
        jmp L115
L114:
        movl -8(%ebp), %eax
        pushl %eax
        movl $3, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L116
        movl $s_14, %eax
        jmp L117
L116:
        movl -8(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L118
        movl $s_15, %eax
        jmp L119
L118:
        movl $s_16, %eax
L119:
L117:
L115:
L113:
        pushl %eax
        call f_tm_puts
        addl $4, %esp
L105:
        call f_tm_nl
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -4(%ebp)
        jmp L102
L103:
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_tm_check:
        pushl %ebp
        movl %esp, %ebp
        subl $32, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L120:
        movl -12(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L122
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L122:
        testl %eax, %eax
        jz L121
        movl -12(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -16(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_sound
        addl $4, %esp
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L123
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl $s_17, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl -12(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $0x5B4E, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L127
        movl -12(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_seal
        addl $4, %esp
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L127:
        testl %eax, %eax
        jz L125
        movl $s_18, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
L125:
        movl $s_19, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl $s_20, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
        jmp L124
L123:
        movl -12(%ebp), %eax
        pushl %eax
        movl $8, %eax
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
        jz L128
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        movl %eax, -20(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_holds
        addl $4, %esp
        movl %eax, -24(%ebp)
        movl $0, %eax
        movl %eax, -28(%ebp)
        movl -24(%ebp), %eax
        movl %eax, -32(%ebp)
L130:
        movl -28(%ebp), %eax
        pushl %eax
        movl -32(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L132
        movl -20(%ebp), %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $229, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L133
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl $s_21, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        movl -20(%ebp), %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $g_TM_FROM, %ebx
        movl (%ebx), %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        pushl %eax
        call f_tm_putn
        addl $4, %esp
        movl $s_22, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
        jmp L132
L133:
L131:
        movl -28(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -28(%ebp)
        jmp L130
L132:
L128:
L124:
        movl -8(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_next
        addl $4, %esp
        movl %eax, -12(%ebp)
        jmp L120
L121:
        movl -8(%ebp), %eax
        pushl %eax
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L135
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        movl $s_23, %eax
        pushl %eax
        call f_tm_puts
        addl $4, %esp
        call f_tm_nl
L135:
        movl -4(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
f_puts:
        pushl %ebp
        movl %esp, %ebp
L137:
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L138
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        call rt_putc
        movl 8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, 8(%ebp)
        jmp L137
L138:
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
        jz L139
        movl $45, %eax
        call rt_putc
        movl 8(%ebp), %eax
        negl %eax
        movl %eax, 8(%ebp)
L139:
        movl 8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L141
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
L141:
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
L143:
        movl 12(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L145
        movl 12(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl 8(%ebp), %eax
        movzbl (%eax), %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L145:
        testl %eax, %eax
        jz L144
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
        jmp L143
L144:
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
L146:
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
        jz L147
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L146
L147:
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
L148:
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L150
        movl $32, %eax
        call rt_putc
L149:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L148
L150:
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
        jz L151
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L151:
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
L153:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L155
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
        jz L156
        movl -8(%ebp), %eax
        movl %ebp, %esp
        popl %ebp
        ret
L156:
L154:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L153
L155:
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
        jz L158
        movl 12(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_24, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L158:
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
        movl $s_25, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_0, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_22, %eax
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
        movl $s_26, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $2, %eax
        movl %eax, -4(%ebp)
        movl $100, %eax
        movl %eax, -16(%ebp)
L160:
        movl -4(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L162
        movl $2, %eax
        movl %eax, -8(%ebp)
        movl $1, %eax
        movl %eax, -12(%ebp)
L163:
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
        jz L164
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
        jz L165
        movl $0, %eax
        movl %eax, -12(%ebp)
        jmp L164
L165:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L163
L164:
        movl -12(%ebp), %eax
        testl %eax, %eax
        jz L167
        movl $32, %eax
        call rt_putc
        movl -4(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
L167:
L161:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L160
L162:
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
        movl $s_27, %eax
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
L169:
        movl -12(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L171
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
L170:
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L169
L171:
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
L172:
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L174
        movl -4(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
L173:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L172
L174:
        movl $s_28, %eax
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
        jz L175
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L175:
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
        movl $s_29, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $g_MOVES, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_30, %eax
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
        jz L177
        movl $s_31, %eax
        movl %eax, 8(%ebp)
L177:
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
        jz L179
        movl $31, %eax
        movl %eax, -4(%ebp)
L179:
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
        movl %eax, -20(%ebp)
L181:
        movl -8(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L183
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
L182:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L181
L183:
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
L184:
        movl -8(%ebp), %eax
        pushl %eax
        movl -24(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L186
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
L187:
        movl -12(%ebp), %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L189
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
        jz L190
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
L190:
L188:
        movl -12(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -12(%ebp)
        jmp L187
L189:
L185:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L184
L186:
        movl $s_32, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $b_WORK, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_33, %eax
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
        movl $s_34, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $32, %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_35, %eax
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
        movl $s_36, %eax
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
        movl $s_37, %eax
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
        movl $s_38, %eax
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
        movl $s_39, %eax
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
        movl $s_40, %eax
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
        movl $s_41, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        notl %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_22, %eax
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
f_room:
        pushl %ebp
        movl %esp, %ebp
        subl $8, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L192
        movl $s_42, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L192:
        call f_tm_largest
        movl %eax, -4(%ebp)
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L194
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_holds
        addl $4, %esp
        movl %eax, -8(%ebp)
        movl $g_OWNER, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_tm_may
        addl $4, %esp
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L196
        movl $g_OWNER, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_tm_may
        addl $4, %esp
        movl %eax, -8(%ebp)
L196:
L194:
        movl -8(%ebp), %eax
        pushl %eax
        movl $64, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L198
        movl $s_43, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L198:
        movl $s_44, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -4(%ebp), %eax
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_45, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -8(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_46, %eax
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
L200:
        movl -8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L201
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
        jz L202
        jmp L200
L202:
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
        jz L206
        movl -12(%ebp), %eax
        pushl %eax
        movl $57, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L206:
        testl %eax, %eax
        jz L204
        movl -12(%ebp), %eax
        pushl %eax
        movl $48, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L205
L204:
        movl -12(%ebp), %eax
        pushl %eax
        movl $97, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L209
        movl -12(%ebp), %eax
        pushl %eax
        movl $102, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L209:
        testl %eax, %eax
        jz L207
        movl -12(%ebp), %eax
        pushl %eax
        movl $87, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L208
L207:
        movl -12(%ebp), %eax
        pushl %eax
        movl $65, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L212
        movl -12(%ebp), %eax
        pushl %eax
        movl $70, %eax
        popl %ebx
        cmpl %eax, %ebx
        setle %al
        movzbl %al, %eax
L212:
        testl %eax, %eax
        jz L210
        movl -12(%ebp), %eax
        pushl %eax
        movl $55, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L211
L210:
        movl -12(%ebp), %eax
        pushl %eax
        movl $46, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L213
        movl $-1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L213:
L211:
L208:
L205:
        movl -16(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L215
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
L215:
        jmp L200
L201:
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
        subl $36, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L217
        call f_room
        movl %ebp, %esp
        popl %ebp
        ret
L217:
        movl $40, %eax
        movl %eax, -4(%ebp)
        movl $s_47, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %eax, -8(%ebp)
L219:
        movl -8(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L220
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
        jz L221
        movl $s_48, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L221:
        movl $b_HEADBUF, %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L219
L220:
        movl $b_HEADBUF, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -12(%ebp)
        movl $b_HEADBUF, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        movl %eax, -16(%ebp)
        movl $b_HEADBUF, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $79, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L223
        movl $b_HEADBUF, %eax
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
        jz L223
        movl $b_HEADBUF, %eax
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
        jz L223
        movl $b_HEADBUF, %eax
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
L223:
        movl %eax, -20(%ebp)
        movl -20(%ebp), %eax
        testl %eax, %eax
        jz L224
        movl $b_HEADBUF, %eax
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
        testl %eax, %eax
        jz L224
        movl -12(%ebp), %eax
        pushl %eax
        movl -4(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L224
        movl -16(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L224
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L224:
        movl %eax, -20(%ebp)
        movl $0, %eax
        movl %eax, -24(%ebp)
        movl -20(%ebp), %eax
        testl %eax, %eax
        jz L225
        movl $g_OWNER, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl -16(%ebp), %eax
        pushl %eax
        movl $1, %eax
        pushl %eax
        movl $4, %eax
        pushl %eax
        movl $b_HEADBUF, %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_give
        addl $20, %esp
        movl %eax, -24(%ebp)
L225:
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L227
        movl $0, %eax
        movl %eax, -32(%ebp)
        movl -4(%ebp), %eax
        movl %eax, -36(%ebp)
L229:
        movl -32(%ebp), %eax
        pushl %eax
        movl -36(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L231
        movl -24(%ebp), %eax
        pushl %eax
        movl -32(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $b_HEADBUF, %eax
        pushl %eax
        movl -32(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        movzbl (%eax), %eax
        popl %ebx
        movb %al, (%ebx)
L230:
        movl -32(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -32(%ebp)
        jmp L229
L231:
L227:
L232:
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
        jz L234
        jmp L233
L234:
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L238
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L238:
        testl %eax, %eax
        jz L236
        movl -24(%ebp), %eax
        pushl %eax
        movl -8(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -28(%ebp), %eax
        popl %ebx
        movb %al, (%ebx)
L236:
        movl -8(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -8(%ebp)
        jmp L232
L233:
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L241
        movl -8(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L241:
        testl %eax, %eax
        jz L239
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L242
        movl -24(%ebp), %eax
        pushl %eax
        call f_tm_take
        addl $4, %esp
L242:
        movl $s_49, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L239:
        movl -24(%ebp), %eax
        pushl %eax
        call f_tm_lock
        addl $4, %esp
        movl -24(%ebp), %eax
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
        movl -24(%ebp), %eax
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
        movl -24(%ebp), %eax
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
        movl -24(%ebp), %eax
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
        movl -24(%ebp), %eax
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
        movl $g_OWNER, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl $g_OWNER, %ebx
        movl %eax, (%ebx)
        movl $s_50, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -24(%ebp), %eax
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
        movl $s_51, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_52, %eax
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
f_drop:
        pushl %ebp
        movl %esp, %ebp
        subl $20, %esp
        movl 8(%ebp), %eax
        pushl %eax
        call f_find
        addl $4, %esp
        movl %eax, -4(%ebp)
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L244
        movl $s_53, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L244:
        movl $0, %eax
        movl %eax, -8(%ebp)
        movl -4(%ebp), %eax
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
        jz L246
        movl -4(%ebp), %eax
        pushl %eax
        movl $16, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_tm_whose
        addl $4, %esp
        movl %eax, -8(%ebp)
L246:
        movl -8(%ebp), %eax
        pushl %eax
        movl $2, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L248
        movl $s_54, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L248:
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_leave
        addl $4, %esp
        movl $b_CAB, %eax
        pushl %eax
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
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
        movl %eax, -12(%ebp)
L250:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L251
        movl $0, %eax
        movl %eax, -16(%ebp)
        movl $5, %eax
        movl %eax, -20(%ebp)
L252:
        movl -16(%ebp), %eax
        pushl %eax
        movl -20(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L254
        movl -4(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl -4(%ebp), %eax
        pushl %eax
        movl $5, %eax
        pushl %eax
        movl -16(%ebp), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        imull %ebx, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        movl %eax, (%ebx)
L253:
        movl -16(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -16(%ebp)
        jmp L252
L254:
        movl -4(%ebp), %eax
        pushl %eax
        movl $20, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L250
L251:
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl $g_COUNT, %ebx
        movl %eax, (%ebx)
        movl $s_55, %eax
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
f_trial:
        pushl %ebp
        movl %esp, %ebp
        subl $24, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L255
        movl $s_56, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L255:
        movl $7, %eax
        pushl %eax
        movl $100, %eax
        pushl %eax
        movl $2, %eax
        pushl %eax
        movl $1, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_give
        addl $20, %esp
        movl %eax, -4(%ebp)
        movl $7, %eax
        pushl %eax
        movl $0x3E8, %eax
        pushl %eax
        movl $2, %eax
        pushl %eax
        movl $2, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_give
        addl $20, %esp
        movl %eax, -8(%ebp)
        movl $8, %eax
        pushl %eax
        movl $64, %eax
        pushl %eax
        movl $2, %eax
        pushl %eax
        movl $3, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_give
        addl $20, %esp
        movl %eax, -12(%ebp)
        movl $s_57, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        call f_tm_list
        movl $s_58, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -8(%ebp), %eax
        pushl %eax
        movl $10, %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        call f_tm_whose
        addl $4, %esp
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_59, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        pushl %eax
        movl $9, %eax
        pushl %eax
        call f_tm_hand
        addl $8, %esp
        movl -12(%ebp), %eax
        pushl %eax
        call f_tm_whose
        addl $4, %esp
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_60, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_61, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $7, %eax
        pushl %eax
        call f_tm_free
        pushl %eax
        movl $2, %eax
        pushl %eax
        movl $3, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_tm_give
        addl $20, %esp
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L257
        movl $s_62, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L258
L257:
        movl $s_63, %eax
        pushl %eax
        call f_say
        addl $4, %esp
L258:
        movl $s_64, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $7, %eax
        pushl %eax
        call f_tm_end_call
        addl $4, %esp
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_65, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_66, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl -8(%ebp), %eax
        pushl %eax
        call f_tm_find
        addl $4, %esp
        movl %eax, -16(%ebp)
        movl -16(%ebp), %eax
        pushl %eax
        movl -16(%ebp), %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        popl %ebx
        addl %ebx, %eax
        pushl %eax
        movl $4, %eax
        popl %ebx
        subl %eax, %ebx
        movl %ebx, %eax
        movl %eax, -20(%ebp)
        call f_tm_largest
        pushl %eax
        call f_tm_inside
        addl $4, %esp
        pushl %eax
        movl $40, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -24(%ebp)
        movl -20(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -24(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        movb %al, (%ebx)
        call f_tm_check
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_67, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl -20(%ebp), %eax
        pushl %eax
        movl $0x5D4E, %eax
        popl %ebx
        movl %eax, (%ebx)
        movl -24(%ebp), %eax
        pushl %eax
        movl $229, %eax
        popl %ebx
        movb %al, (%ebx)
        movl $7, %eax
        pushl %eax
        call f_tm_leave
        addl $4, %esp
        movl $9, %eax
        pushl %eax
        call f_tm_leave
        addl $4, %esp
        movl $s_68, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        call f_tm_check
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_69, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        call f_tm_list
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
L259:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L261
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
        movl $s_70, %eax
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
L260:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L259
L261:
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
        movl $s_71, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $0, %eax
        movl %eax, -4(%ebp)
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        movl %eax, -12(%ebp)
L262:
        movl -4(%ebp), %eax
        pushl %eax
        movl -12(%ebp), %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L264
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
        jz L267
        movl -8(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        movl $s_72, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L267:
        testl %eax, %eax
        jz L265
        movl $s_70, %eax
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
        movl $s_73, %eax
        pushl %eax
        call f_run
        addl $8, %esp
L265:
L263:
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L262
L264:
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
L268:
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
        jz L270
        jmp L268
L270:
        movl -8(%ebp), %eax
        pushl %eax
        movl $13, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L272
        jmp L269
L272:
        movl -8(%ebp), %eax
        pushl %eax
        movl $8, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jnz L276
        movl -8(%ebp), %eax
        pushl %eax
        movl $127, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
L276:
        testl %eax, %eax
        jz L274
        movl -4(%ebp), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setg %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L277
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
L277:
        jmp L268
L274:
        movl -8(%ebp), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setge %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L281
        movl -4(%ebp), %eax
        pushl %eax
        movl $78, %eax
        popl %ebx
        cmpl %eax, %ebx
        setl %al
        movzbl %al, %eax
L281:
        testl %eax, %eax
        jz L279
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
L279:
        jmp L268
L269:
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
L282:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L284
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L284:
        testl %eax, %eax
        jz L283
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L282
L283:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L285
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
L287:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L288
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L287
L288:
L285:
        movl $b_LINE, %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L289
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L289:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_74, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L291
        movl $s_75, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_76, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_77, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_78, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_79, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_80, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_81, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_82, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_83, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_84, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_85, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_86, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L291:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_87, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L293
        call f_listing
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L293:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_88, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L295
        call f_selftest
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L295:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_89, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L297
        movl $0, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L297:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_90, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L299
        call f_room
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L299:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_91, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L301
        call f_load
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L301:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_92, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L303
        movl -4(%ebp), %eax
        pushl %eax
        call f_drop
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L303:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_93, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L305
        call f_tm_list
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L305:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_94, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L307
        call f_tm_check
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_95, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L307:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_96, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L309
        call f_trial
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L309:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_97, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jnz L313
        movl $b_LINE, %eax
        pushl %eax
        movl $s_98, %eax
        pushl %eax
        call f_same
        addl $8, %esp
L313:
        testl %eax, %eax
        jz L311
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
        jz L314
        movl $s_53, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L315
L314:
        movl $b_LINE, %eax
        pushl %eax
        movl $s_98, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L316
        movl $s_99, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl -12(%ebp), %eax
        movl (%eax), %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_100, %eax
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
        movl $s_101, %eax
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
        jmp L317
L316:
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
        jz L318
        movl $s_102, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        jmp L319
L318:
        movl -12(%ebp), %eax
        pushl %eax
        movl $12, %eax
        popl %ebx
        addl %ebx, %eax
        movl (%eax), %eax
        pushl %eax
        call f_say
        addl $4, %esp
L319:
L317:
L315:
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L311:
        movl $b_LINE, %eax
        movl %eax, -8(%ebp)
        movl $b_LINE, %eax
        pushl %eax
        movl $s_103, %eax
        pushl %eax
        call f_same
        addl $8, %esp
        testl %eax, %eax
        jz L320
        movl -4(%ebp), %eax
        movl %eax, -8(%ebp)
L322:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $0, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L324
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        setne %al
        movzbl %al, %eax
L324:
        testl %eax, %eax
        jz L323
        movl -4(%ebp), %eax
        pushl %eax
        movl $1, %eax
        popl %ebx
        addl %ebx, %eax
        movl %eax, -4(%ebp)
        jmp L322
L323:
        movl -4(%ebp), %eax
        movzbl (%eax), %eax
        pushl %eax
        movl $32, %eax
        popl %ebx
        cmpl %eax, %ebx
        sete %al
        movzbl %al, %eax
        testl %eax, %eax
        jz L325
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
L325:
L320:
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
        jz L327
        movl $s_104, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $1, %eax
        movl %ebp, %esp
        popl %ebp
        ret
L327:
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
        movl $s_105, %eax
        pushl %eax
        movl $s_106, %eax
        pushl %eax
        movl $s_107, %eax
        pushl %eax
        movl $s_108, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_109, %eax
        pushl %eax
        movl $s_106, %eax
        pushl %eax
        movl $s_110, %eax
        pushl %eax
        movl $s_111, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_112, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_114, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_hello, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_115, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_116, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_primes, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_117, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_118, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_fib, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_119, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_120, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_total, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_121, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_122, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_hanoi, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_123, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_124, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_sort, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_125, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_126, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_bits, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        movl $s_72, %eax
        pushl %eax
        movl $s_113, %eax
        pushl %eax
        movl $s_127, %eax
        pushl %eax
        movl $0, %eax
        pushl %eax
        movl $f_echo, %eax
        pushl %eax
        call f_put
        addl $20, %esp
        call f_nl
        movl $b_SLOTS, %eax
        pushl %eax
        movl $0x40000, %eax
        pushl %eax
        call f_tm_start
        addl $8, %esp
        movl $s_128, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $s_0, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_129, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $g_COUNT, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_130, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        movl $s_131, %eax
        pushl %eax
        call f_puts
        addl $4, %esp
        movl $g_TM_BYTES, %ebx
        movl (%ebx), %eax
        pushl %eax
        call f_putn
        addl $4, %esp
        movl $s_132, %eax
        pushl %eax
        call f_say
        addl $4, %esp
        call f_selftest
L329:
        movl $s_133, %eax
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
        jz L331
        jmp L330
L331:
        jmp L329
L330:
        movl $s_134, %eax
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
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 4
g_TM_BYTES: .skip 4
g_TM_FAULTS: .skip 4
g_COUNT: .skip 4
g_MOVES: .skip 4
g_OWNER: .skip 4
boot_stack: .skip 65536
boot_stack_top:
bss_end:
