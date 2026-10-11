# Seed.asmo for x86-64
# written by py2asm for many machines (pyton/py2many.py) for GNU as, Intel syntax; to be linked with -Ttext=0x100000 and written out as a flat binary

.intel_syntax noprefix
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
        movabs rsp, OFFSET boot_stack_top
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        mov rcx, rax
rt_putc_wait:
        mov edx, 0x3FD
        in al, dx
        test al, 32
        jz rt_putc_wait
        mov rax, rcx
        mov edx, 0x3F8
        out dx, al
        ret
rt_getc:
        mov edx, 0x3FD
        in al, dx
        test al, 1
        jz rt_getc_none
        mov edx, 0x3F8
        in al, dx
        movzx rax, al
        ret
rt_getc_none:
        mov rax, -1
        ret
f___start:
        push rbp
        mov rbp, rsp
        call f_main
        jmp halted
f_puts:
        push rbp
        mov rbp, rsp
L1:
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L2
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+16], rax
        jmp L1
L2:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_nl:
        push rbp
        mov rbp, rsp
        mov rax, 13
        call rt_putc
        mov rax, 10
        call rt_putc
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_say:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_puts
        add rsp, 8
        call f_nl
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_putn:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L3
        mov rax, 45
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        neg rax
        mov QWORD PTR [rbp+16], rax
L3:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L5
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        push rax
        call f_putn
        add rsp, 8
L5:
        mov rax, 48
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        mov rax, rdx
        pop rbx
        add rax, rbx
        call rt_putc
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_same:
        push rbp
        mov rbp, rsp
L7:
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L9
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L9:
        test rax, rax
        jz L8
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+24], rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+16], rax
        jmp L7
L8:
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_length:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
L10:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L11
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L10
L11:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_pad:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_length
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+16]
        mov QWORD PTR [rbp-16], rax
L12:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L14
        mov rax, 32
        call rt_putc
L13:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L12
L14:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_put:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 16
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L15
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L15:
        movabs rax, OFFSET b_CAB
        push rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp+48]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+32]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+24]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movabs rbx, OFFSET g_COUNT
        mov QWORD PTR [rbx], rax
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_find:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L17:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L19
        movabs rax, OFFSET b_CAB
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L20
        mov rax, QWORD PTR [rbp-16]
        mov rsp, rbp
        pop rbp
        ret
L20:
L18:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L17
L19:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_run:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L22
        mov rax, QWORD PTR [rbp+24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_1
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L22:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        call rax
        add rsp, 8
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_hello:
        push rbp
        mov rbp, rsp
        movabs rax, OFFSET s_2
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_0
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_3
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_primes:
        push rbp
        mov rbp, rsp
        sub rsp, 32
        movabs rax, OFFSET s_4
        push rax
        call f_puts
        add rsp, 8
        mov rax, 2
        mov QWORD PTR [rbp-8], rax
        mov rax, 100
        mov QWORD PTR [rbp-32], rax
L24:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L26
        mov rax, 2
        mov QWORD PTR [rbp-16], rax
        mov rax, 1
        mov QWORD PTR [rbp-24], rax
L27:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        imul rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
        test rax, rax
        jz L28
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        mov rax, rdx
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L29
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        jmp L28
L29:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L27
L28:
        mov rax, QWORD PTR [rbp-24]
        test rax, rax
        jz L31
        mov rax, 32
        call rt_putc
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_putn
        add rsp, 8
L31:
L25:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L24
L26:
        call f_nl
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_fib:
        push rbp
        mov rbp, rsp
        sub rsp, 40
        movabs rax, OFFSET s_5
        push rax
        call f_puts
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, 1
        mov QWORD PTR [rbp-16], rax
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        mov rax, 23
        mov QWORD PTR [rbp-40], rax
L33:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L35
        mov rax, 32
        call rt_putc
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_putn
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-16]
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-32]
        mov QWORD PTR [rbp-16], rax
L34:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L33
L35:
        call f_nl
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_total:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, 1
        mov QWORD PTR [rbp-16], rax
        mov rax, 101
        mov QWORD PTR [rbp-24], rax
L36:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L38
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L37:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L36
L38:
        movabs rax, OFFSET s_6
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_putn
        add rsp, 8
        call f_nl
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_move:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+40]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L39
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L39:
        mov rax, QWORD PTR [rbp+40]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_move
        add rsp, 32
        movabs rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movabs rbx, OFFSET g_MOVES
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+40]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp+32]
        push rax
        call f_move
        add rsp, 32
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_hanoi:
        push rbp
        mov rbp, rsp
        mov rax, 0
        movabs rbx, OFFSET g_MOVES
        mov QWORD PTR [rbx], rax
        mov rax, 10
        push rax
        mov rax, 1
        push rax
        mov rax, 3
        push rax
        mov rax, 2
        push rax
        call f_move
        add rsp, 32
        movabs rax, OFFSET s_7
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_8
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_sort:
        push rbp
        mov rbp, rsp
        sub rsp, 56
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L41
        movabs rax, OFFSET s_9
        mov QWORD PTR [rbp+16], rax
L41:
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_length
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 31
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L43
        mov rax, 31
        mov QWORD PTR [rbp-8], rax
L43:
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-40], rax
L45:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L47
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        pop rbx
        mov BYTE PTR [rbx], al
L46:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L45
L47:
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-48], rax
L48:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-48]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L50
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-56], rax
L51:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L53
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L54
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        mov QWORD PTR [rbp-32], rax
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        pop rbx
        mov BYTE PTR [rbx], al
        movabs rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        mov BYTE PTR [rbx], al
L54:
L52:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L51
L53:
L49:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L48
L50:
        movabs rax, OFFSET s_10
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET b_WORK
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_11
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_bits:
        push rbp
        mov rbp, rsp
        sub rsp, 32
        mov rax, 7
        mov QWORD PTR [rbp-8], rax
        mov rax, -6
        mov QWORD PTR [rbp-16], rax
        mov rax, 12
        mov QWORD PTR [rbp-24], rax
        mov rax, 0x7530
        mov QWORD PTR [rbp-32], rax
        movabs rax, OFFSET s_12
        push rax
        call f_puts
        add rsp, 8
        mov rax, 64
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_13
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        imul rax, rbx
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_14
        push rax
        call f_puts
        add rsp, 8
        mov rax, 1
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        mov rcx, rax
        mov rax, rbx
        shl rax, cl
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_15
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 9
        pop rbx
        sub rbx, rax
        mov rax, rbx
        pop rbx
        mov rcx, rax
        mov rax, rbx
        sar rax, cl
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_16
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_17
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        mov rax, rdx
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_18
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        xor rax, rbx
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_19
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        not rax
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_3
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_echo:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_free_place:
        push rbp
        mov rbp, rsp
        movabs rax, OFFSET b_SLOTS
        push rax
        movabs rbx, OFFSET g_USED
        mov rax, QWORD PTR [rbx]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 15
        pop rbx
        add rax, rbx
        push rax
        mov rax, -16
        pop rbx
        and rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_room:
        push rbp
        mov rbp, rsp
        mov rax, 0x40000
        push rax
        mov rax, 0x100
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L56
        movabs rax, OFFSET s_20
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L56:
        movabs rax, OFFSET s_21
        push rax
        call f_puts
        add rsp, 8
        call f_free_place
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET b_SLOTS
        push rax
        mov rax, 0x40000
        pop rbx
        add rax, rbx
        push rax
        call f_free_place
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_23
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_hexin:
        push rbp
        mov rbp, rsp
        sub rsp, 32
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
L58:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L59
        call rt_getc
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L60
        jmp L58
L60:
        mov rax, -1
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 48
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L64
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 57
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L64:
        test rax, rax
        jz L62
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 48
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L63
L62:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 97
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L67
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 102
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L67:
        test rax, rax
        jz L65
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 87
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L66
L65:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 65
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L70
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 70
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L70:
        test rax, rax
        jz L68
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 55
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L69
L68:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 46
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L71
        mov rax, -1
        mov rsp, rbp
        pop rbp
        ret
L71:
L69:
L66:
L63:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L73
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        imul rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
L73:
        jmp L58
L59:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_load:
        push rbp
        mov rbp, rsp
        sub rsp, 56
        mov rax, 0x40000
        push rax
        mov rax, 0x100
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L75
        call f_room
        mov rsp, rbp
        pop rbp
        ret
L75:
        call f_free_place
        mov QWORD PTR [rbp-8], rax
        mov rax, 72
        mov QWORD PTR [rbp-16], rax
        movabs rax, OFFSET s_24
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
L77:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L78
        call f_hexin
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L79
        movabs rax, OFFSET s_25
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L79:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L77
L78:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 79
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 77
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 2
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 83
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 3
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 65
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 4
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L81:
        mov QWORD PTR [rbp-48], rax
        mov rax, QWORD PTR [rbp-48]
        test rax, rax
        jz L82
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L82
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L82
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L82
        mov rax, QWORD PTR [rbp-40]
        push rax
        movabs rax, OFFSET b_SLOTS
        push rax
        mov rax, 0x40000
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
        test rax, rax
        jz L82
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 16
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L82:
        mov QWORD PTR [rbp-48], rax
L83:
        call f_hexin
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L85
        jmp L84
L85:
        mov rax, QWORD PTR [rbp-48]
        test rax, rax
        jz L89
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L89:
        test rax, rax
        jz L87
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        mov BYTE PTR [rbx], al
L87:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L83
L84:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L92
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L92:
        test rax, rax
        jz L90
        movabs rax, OFFSET s_26
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L90:
L93:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L94
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L93
L94:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 48
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 56
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_put
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        add rax, rbx
        push rax
        movabs rax, OFFSET b_SLOTS
        pop rbx
        sub rbx, rax
        mov rax, rbx
        movabs rbx, OFFSET g_USED
        mov QWORD PTR [rbx], rax
        movabs rax, OFFSET s_27
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_28
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_29
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_listing:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L95:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L97
        movabs rax, OFFSET b_CAB
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        movabs rax, OFFSET s_30
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 10
        push rax
        call f_pad
        add rsp, 16
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 6
        push rax
        call f_pad
        add rsp, 16
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_say
        add rsp, 8
L96:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L95
L97:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_selftest:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        movabs rax, OFFSET s_31
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L98:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L100
        movabs rax, OFFSET b_CAB
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L103
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        movabs rax, OFFSET s_32
        push rax
        call f_same
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L103:
        test rax, rax
        jz L101
        movabs rax, OFFSET s_30
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 8
        push rax
        call f_pad
        add rsp, 16
        mov rax, QWORD PTR [rbp-16]
        push rax
        movabs rax, OFFSET s_33
        push rax
        call f_run
        add rsp, 16
L101:
L99:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L98
L100:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_readline:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
L104:
        call rt_getc
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L106
        jmp L104
L106:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 13
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L108
        jmp L105
L108:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L112
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 127
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L112:
        test rax, rax
        jz L110
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L113
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, 8
        call rt_putc
        mov rax, 32
        call rt_putc
        mov rax, 8
        call rt_putc
L113:
        jmp L104
L110:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L117
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 78
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L117:
        test rax, rax
        jz L115
        movabs rax, OFFSET b_LINE
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-16]
        call rt_putc
L115:
        jmp L104
L105:
        movabs rax, OFFSET b_LINE
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        call f_nl
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_command:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        movabs rax, OFFSET b_LINE
        mov QWORD PTR [rbp-8], rax
L118:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L120
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L120:
        test rax, rax
        jz L119
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L118
L119:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L121
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L123:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L124
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L123
L124:
L121:
        movabs rax, OFFSET b_LINE
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L125
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L125:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_34
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L127
        movabs rax, OFFSET s_35
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_36
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_37
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_38
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_39
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_40
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_41
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_42
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L127:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_43
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L129
        call f_listing
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L129:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_44
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L131
        call f_selftest
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L131:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_45
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L133
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L133:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_46
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L135
        call f_room
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L135:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_47
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L137
        call f_load
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L137:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_48
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jnz L141
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_49
        push rax
        call f_same
        add rsp, 16
L141:
        test rax, rax
        jz L139
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_find
        add rsp, 8
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L142
        movabs rax, OFFSET s_50
        push rax
        call f_say
        add rsp, 8
        jmp L143
L142:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_49
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L144
        movabs rax, OFFSET s_51
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_52
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_53
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_say
        add rsp, 8
        jmp L145
L144:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L146
        movabs rax, OFFSET s_54
        push rax
        call f_say
        add rsp, 8
        jmp L147
L146:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_say
        add rsp, 8
L147:
L145:
L143:
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L139:
        movabs rax, OFFSET b_LINE
        mov QWORD PTR [rbp-16], rax
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_55
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L148
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-16], rax
L150:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L152
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L152:
        test rax, rax
        jz L151
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L150
L151:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L153
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L153:
L148:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_find
        add rsp, 8
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L155
        movabs rax, OFFSET s_56
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L155:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_run
        add rsp, 16
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_main:
        push rbp
        mov rbp, rsp
        movabs rax, OFFSET s_57
        push rax
        movabs rax, OFFSET s_58
        push rax
        movabs rax, OFFSET s_59
        push rax
        movabs rax, OFFSET s_60
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_61
        push rax
        movabs rax, OFFSET s_58
        push rax
        movabs rax, OFFSET s_62
        push rax
        movabs rax, OFFSET s_63
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_64
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_66
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hello
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_67
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_68
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_primes
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_69
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_70
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_fib
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_71
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_72
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_total
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_73
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_74
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hanoi
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_75
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_76
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_sort
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_77
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_78
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_bits
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_32
        push rax
        movabs rax, OFFSET s_65
        push rax
        movabs rax, OFFSET s_79
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_echo
        push rax
        call f_put
        add rsp, 40
        call f_nl
        movabs rax, OFFSET s_80
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_0
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_81
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_82
        push rax
        call f_say
        add rsp, 8
        call f_selftest
L157:
        movabs rax, OFFSET s_83
        push rax
        call f_puts
        add rsp, 8
        call f_readline
        call f_command
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L159
        jmp L158
L159:
        jmp L157
L158:
        movabs rax, OFFSET s_84
        push rax
        call f_say
        add rsp, 8
        jmp halted
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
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
