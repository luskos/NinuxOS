; Seed.asmo for x86-64
; written by py2asm for many machines (pyton/py2many.py) for YASM:  yasm -f bin seed.yasm.asm -o seed.bin

bits 64
org 0x100000
section .text

mb_header:
        dd 0x1BADB002, 0x10000, 0xE4514FFE, mb_header, mb_header, load_end, bss_end, boot
boot:
        ; to long mode: page tables for the first gigabyte, then 64 bits
        db 250, 191, 0, 0, 1, 0, 49, 192, 185, 0, 12, 0, 0, 243, 171, 199
        db 5, 0, 0, 1, 0, 3, 16, 1, 0, 199, 5, 0, 16, 1, 0, 3
        db 32, 1, 0, 191, 0, 32, 1, 0, 184, 131, 0, 0, 0, 185, 0, 2
        db 0, 0, 137, 7, 199, 71, 4, 0, 0, 0, 0, 5, 0, 0, 32, 0
        db 131, 199, 8, 226, 237, 184, 0, 0, 1, 0, 15, 34, 216, 15, 32, 224
        db 131, 200, 32, 15, 34, 224, 185, 128, 0, 0, 192, 15, 50, 13, 0, 1
        db 0, 0, 15, 48, 15, 32, 192, 13, 1, 0, 0, 128, 15, 34, 192, 15
        db 1, 21, 184, 0, 16, 0, 234, 190, 0, 16, 0, 8, 0, 144, 144, 144
        db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 154, 32, 0
        db 0, 0, 0, 0, 0, 146, 0, 0, 23, 0, 160, 0, 16, 0, 49, 192
        db 142, 216, 142, 192, 142, 208, 144, 144, 144, 144, 144, 144, 144, 144, 144, 144
        mov rsp, boot_stack_top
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
        mov rax, qword [rbp+16]
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L2
        mov rax, qword [rbp+16]
        movzx rax, byte [rax]
        call rt_putc
        mov rax, qword [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp+16], rax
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
        mov rax, qword [rbp+16]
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
        mov rax, qword [rbp+16]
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
        mov rax, qword [rbp+16]
        neg rax
        mov qword [rbp+16], rax
L3:
        mov rax, qword [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L5
        mov rax, qword [rbp+16]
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
        mov rax, qword [rbp+16]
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
        mov rax, qword [rbp+24]
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L9
        mov rax, qword [rbp+24]
        movzx rax, byte [rax]
        push rax
        mov rax, qword [rbp+16]
        movzx rax, byte [rax]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L9:
        test rax, rax
        jz L8
        mov rax, qword [rbp+24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp+24], rax
        mov rax, qword [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp+16], rax
        jmp L7
L8:
        mov rax, qword [rbp+24]
        movzx rax, byte [rax]
        push rax
        mov rax, qword [rbp+16]
        movzx rax, byte [rax]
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
        mov qword [rbp-8], rax
L10:
        mov rax, qword [rbp+16]
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L11
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L10
L11:
        mov rax, qword [rbp-8]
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
        mov rax, qword [rbp+24]
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp+24]
        push rax
        call f_length
        add rsp, 8
        mov qword [rbp-8], rax
        mov rax, qword [rbp+16]
        mov qword [rbp-16], rax
L12:
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L14
        mov rax, 32
        call rt_putc
L13:
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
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
        mov rbx, g_COUNT
        mov rax, qword [rbx]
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
        mov rax, b_CAB
        push rax
        mov rbx, g_COUNT
        mov rax, qword [rbx]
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
        mov qword [rbp-8], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp+48]
        pop rbx
        mov qword [rbx], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp+40]
        pop rbx
        mov qword [rbx], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp+32]
        pop rbx
        mov qword [rbx], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp+24]
        pop rbx
        mov qword [rbx], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp+16]
        pop rbx
        mov qword [rbx], rax
        mov rbx, g_COUNT
        mov rax, qword [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rbx, g_COUNT
        mov qword [rbx], rax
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
        mov qword [rbp-8], rax
        mov rbx, g_COUNT
        mov rax, qword [rbx]
        mov qword [rbp-24], rax
L17:
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L19
        mov rax, b_CAB
        push rax
        mov rax, qword [rbp-8]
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
        mov qword [rbp-16], rax
        mov rax, qword [rbp-16]
        mov rax, qword [rax]
        push rax
        mov rax, qword [rbp+16]
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L20
        mov rax, qword [rbp-16]
        mov rsp, rbp
        pop rbp
        ret
L20:
L18:
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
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
        mov rax, qword [rbp+24]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        mov qword [rbp-8], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L22
        mov rax, qword [rbp+24]
        mov rax, qword [rax]
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_1
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L22:
        mov rax, qword [rbp+16]
        push rax
        mov rax, qword [rbp-8]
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
        mov rax, s_2
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_0
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_3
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
        mov rax, s_4
        push rax
        call f_puts
        add rsp, 8
        mov rax, 2
        mov qword [rbp-8], rax
        mov rax, 100
        mov qword [rbp-32], rax
L24:
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L26
        mov rax, 2
        mov qword [rbp-16], rax
        mov rax, 1
        mov qword [rbp-24], rax
L27:
        mov rax, qword [rbp-16]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        imul rax, rbx
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
        test rax, rax
        jz L28
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-16]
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
        mov qword [rbp-24], rax
        jmp L28
L29:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-16], rax
        jmp L27
L28:
        mov rax, qword [rbp-24]
        test rax, rax
        jz L31
        mov rax, 32
        call rt_putc
        mov rax, qword [rbp-8]
        push rax
        call f_putn
        add rsp, 8
L31:
L25:
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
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
        mov rax, s_5
        push rax
        call f_puts
        add rsp, 8
        mov rax, 0
        mov qword [rbp-8], rax
        mov rax, 1
        mov qword [rbp-16], rax
        mov rax, 0
        mov qword [rbp-24], rax
        mov rax, 23
        mov qword [rbp-40], rax
L33:
        mov rax, qword [rbp-24]
        push rax
        mov rax, qword [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L35
        mov rax, 32
        call rt_putc
        mov rax, qword [rbp-16]
        push rax
        call f_putn
        add rsp, 8
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        add rax, rbx
        mov qword [rbp-32], rax
        mov rax, qword [rbp-16]
        mov qword [rbp-8], rax
        mov rax, qword [rbp-32]
        mov qword [rbp-16], rax
L34:
        mov rax, qword [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-24], rax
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
        mov qword [rbp-8], rax
        mov rax, 1
        mov qword [rbp-16], rax
        mov rax, 101
        mov qword [rbp-24], rax
L36:
        mov rax, qword [rbp-16]
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L38
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
L37:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-16], rax
        jmp L36
L38:
        mov rax, s_6
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-8]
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
        mov rax, qword [rbp+40]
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
        mov rax, qword [rbp+40]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, qword [rbp+32]
        push rax
        mov rax, qword [rbp+16]
        push rax
        mov rax, qword [rbp+24]
        push rax
        call f_move
        add rsp, 32
        mov rbx, g_MOVES
        mov rax, qword [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rbx, g_MOVES
        mov qword [rbx], rax
        mov rax, qword [rbp+40]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, qword [rbp+16]
        push rax
        mov rax, qword [rbp+24]
        push rax
        mov rax, qword [rbp+32]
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
        mov rbx, g_MOVES
        mov qword [rbx], rax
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
        mov rax, s_7
        push rax
        call f_puts
        add rsp, 8
        mov rbx, g_MOVES
        mov rax, qword [rbx]
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_8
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
        mov rax, qword [rbp+16]
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L41
        mov rax, s_9
        mov qword [rbp+16], rax
L41:
        mov rax, qword [rbp+16]
        push rax
        call f_length
        add rsp, 8
        mov qword [rbp-8], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 31
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L43
        mov rax, 31
        mov qword [rbp-8], rax
L43:
        mov rax, 0
        mov qword [rbp-16], rax
        mov rax, qword [rbp-8]
        mov qword [rbp-40], rax
L45:
        mov rax, qword [rbp-16]
        push rax
        mov rax, qword [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L47
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp+16]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        pop rbx
        mov byte [rbx], al
L46:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-16], rax
        jmp L45
L47:
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov byte [rbx], al
        mov rax, 0
        mov qword [rbp-16], rax
        mov rax, qword [rbp-8]
        mov qword [rbp-48], rax
L48:
        mov rax, qword [rbp-16]
        push rax
        mov rax, qword [rbp-48]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L50
        mov rax, 0
        mov qword [rbp-24], rax
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov qword [rbp-56], rax
L51:
        mov rax, qword [rbp-24]
        push rax
        mov rax, qword [rbp-56]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L53
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        push rax
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L54
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        mov qword [rbp-32], rax
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movzx rax, byte [rax]
        pop rbx
        mov byte [rbx], al
        mov rax, b_WORK
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp-32]
        pop rbx
        mov byte [rbx], al
L54:
L52:
        mov rax, qword [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-24], rax
        jmp L51
L53:
L49:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-16], rax
        jmp L48
L50:
        mov rax, s_10
        push rax
        call f_puts
        add rsp, 8
        mov rax, b_WORK
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_11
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
        mov qword [rbp-8], rax
        mov rax, -6
        mov qword [rbp-16], rax
        mov rax, 12
        mov qword [rbp-24], rax
        mov rax, 0x7530
        mov qword [rbp-32], rax
        mov rax, s_12
        push rax
        call f_puts
        add rsp, 8
        mov rax, 64
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_13
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        imul rax, rbx
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_14
        push rax
        call f_puts
        add rsp, 8
        mov rax, 1
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        mov rcx, rax
        mov rax, rbx
        shl rax, cl
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_15
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-32]
        push rax
        mov rax, qword [rbp-24]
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
        mov rax, s_16
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-32]
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_17
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-32]
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        mov rax, rdx
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_18
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-24]
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        xor rax, rbx
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_19
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-24]
        not rax
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_3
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
        mov rax, qword [rbp+16]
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
        mov qword [rbp-8], rax
        mov rbx, g_COUNT
        mov rax, qword [rbx]
        mov qword [rbp-24], rax
L56:
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L58
        mov rax, b_CAB
        push rax
        mov rax, qword [rbp-8]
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
        mov qword [rbp-16], rax
        mov rax, s_20
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-16]
        mov rax, qword [rax]
        push rax
        mov rax, 10
        push rax
        call f_pad
        add rsp, 16
        mov rax, qword [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        mov rax, 6
        push rax
        call f_pad
        add rsp, 16
        mov rax, qword [rbp-16]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        call f_say
        add rsp, 8
L57:
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L56
L58:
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
        mov rax, s_21
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov qword [rbp-8], rax
        mov rbx, g_COUNT
        mov rax, qword [rbx]
        mov qword [rbp-24], rax
L59:
        mov rax, qword [rbp-8]
        push rax
        mov rax, qword [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L61
        mov rax, b_CAB
        push rax
        mov rax, qword [rbp-8]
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
        mov qword [rbp-16], rax
        mov rax, qword [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L64
        mov rax, qword [rbp-16]
        mov rax, qword [rax]
        push rax
        mov rax, s_22
        push rax
        call f_same
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L64:
        test rax, rax
        jz L62
        mov rax, s_20
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-16]
        mov rax, qword [rax]
        push rax
        mov rax, 8
        push rax
        call f_pad
        add rsp, 16
        mov rax, qword [rbp-16]
        push rax
        mov rax, s_23
        push rax
        call f_run
        add rsp, 16
L62:
L60:
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L59
L61:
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
        mov qword [rbp-8], rax
L65:
        call rt_getc
        mov qword [rbp-16], rax
        mov rax, qword [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L67
        jmp L65
L67:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 13
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L69
        jmp L66
L69:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L73
        mov rax, qword [rbp-16]
        push rax
        mov rax, 127
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L73:
        test rax, rax
        jz L71
        mov rax, qword [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L74
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov qword [rbp-8], rax
        mov rax, 8
        call rt_putc
        mov rax, 32
        call rt_putc
        mov rax, 8
        call rt_putc
L74:
        jmp L65
L71:
        mov rax, qword [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L78
        mov rax, qword [rbp-8]
        push rax
        mov rax, 78
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L78:
        test rax, rax
        jz L76
        mov rax, b_LINE
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, qword [rbp-16]
        pop rbx
        mov byte [rbx], al
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        mov rax, qword [rbp-16]
        call rt_putc
L76:
        jmp L65
L66:
        mov rax, b_LINE
        push rax
        mov rax, qword [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov byte [rbx], al
        call f_nl
        mov rax, qword [rbp-8]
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
        mov rax, b_LINE
        mov qword [rbp-8], rax
L79:
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L81:
        test rax, rax
        jz L80
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L79
L80:
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L82
        mov rax, qword [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        mov byte [rbx], al
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
L84:
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L85
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L84
L85:
L82:
        mov rax, b_LINE
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L86
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L86:
        mov rax, b_LINE
        push rax
        mov rax, s_24
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L88
        mov rax, s_25
        push rax
        call f_say
        add rsp, 8
        mov rax, s_26
        push rax
        call f_say
        add rsp, 8
        mov rax, s_27
        push rax
        call f_say
        add rsp, 8
        mov rax, s_28
        push rax
        call f_say
        add rsp, 8
        mov rax, s_29
        push rax
        call f_say
        add rsp, 8
        mov rax, s_30
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L88:
        mov rax, b_LINE
        push rax
        mov rax, s_31
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L90
        call f_listing
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L90:
        mov rax, b_LINE
        push rax
        mov rax, s_32
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L92
        call f_selftest
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L92:
        mov rax, b_LINE
        push rax
        mov rax, s_33
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L94
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L94:
        mov rax, b_LINE
        push rax
        mov rax, s_34
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jnz L98
        mov rax, b_LINE
        push rax
        mov rax, s_35
        push rax
        call f_same
        add rsp, 16
L98:
        test rax, rax
        jz L96
        mov rax, qword [rbp-8]
        push rax
        call f_find
        add rsp, 8
        mov qword [rbp-24], rax
        mov rax, qword [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L99
        mov rax, s_36
        push rax
        call f_say
        add rsp, 8
        jmp L100
L99:
        mov rax, b_LINE
        push rax
        mov rax, s_35
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L101
        mov rax, s_37
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-24]
        mov rax, qword [rax]
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_38
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-24]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_39
        push rax
        call f_puts
        add rsp, 8
        mov rax, qword [rbp-24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        call f_say
        add rsp, 8
        jmp L102
L101:
        mov rax, qword [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L103
        mov rax, s_40
        push rax
        call f_say
        add rsp, 8
        jmp L104
L103:
        mov rax, qword [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, qword [rax]
        push rax
        call f_say
        add rsp, 8
L104:
L102:
L100:
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L96:
        mov rax, b_LINE
        mov qword [rbp-16], rax
        mov rax, b_LINE
        push rax
        mov rax, s_41
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L105
        mov rax, qword [rbp-8]
        mov qword [rbp-16], rax
L107:
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L109
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L109:
        test rax, rax
        jz L108
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
        jmp L107
L108:
        mov rax, qword [rbp-8]
        movzx rax, byte [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L110
        mov rax, qword [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        mov byte [rbx], al
        mov rax, qword [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov qword [rbp-8], rax
L110:
L105:
        mov rax, qword [rbp-16]
        push rax
        call f_find
        add rsp, 8
        mov qword [rbp-24], rax
        mov rax, qword [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L112
        mov rax, s_42
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L112:
        mov rax, qword [rbp-24]
        push rax
        mov rax, qword [rbp-8]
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
        mov rax, s_43
        push rax
        mov rax, s_44
        push rax
        mov rax, s_45
        push rax
        mov rax, s_46
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        mov rax, s_47
        push rax
        mov rax, s_44
        push rax
        mov rax, s_48
        push rax
        mov rax, s_49
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        mov rax, s_50
        push rax
        mov rax, s_51
        push rax
        mov rax, s_52
        push rax
        mov rax, 0
        push rax
        mov rax, f_hello
        push rax
        call f_put
        add rsp, 40
        mov rax, s_53
        push rax
        mov rax, s_51
        push rax
        mov rax, s_54
        push rax
        mov rax, 0
        push rax
        mov rax, f_primes
        push rax
        call f_put
        add rsp, 40
        mov rax, s_55
        push rax
        mov rax, s_51
        push rax
        mov rax, s_56
        push rax
        mov rax, 0
        push rax
        mov rax, f_fib
        push rax
        call f_put
        add rsp, 40
        mov rax, s_57
        push rax
        mov rax, s_51
        push rax
        mov rax, s_58
        push rax
        mov rax, 0
        push rax
        mov rax, f_total
        push rax
        call f_put
        add rsp, 40
        mov rax, s_59
        push rax
        mov rax, s_51
        push rax
        mov rax, s_60
        push rax
        mov rax, 0
        push rax
        mov rax, f_hanoi
        push rax
        call f_put
        add rsp, 40
        mov rax, s_61
        push rax
        mov rax, s_51
        push rax
        mov rax, s_62
        push rax
        mov rax, 0
        push rax
        mov rax, f_sort
        push rax
        call f_put
        add rsp, 40
        mov rax, s_63
        push rax
        mov rax, s_51
        push rax
        mov rax, s_64
        push rax
        mov rax, 0
        push rax
        mov rax, f_bits
        push rax
        call f_put
        add rsp, 40
        mov rax, s_22
        push rax
        mov rax, s_51
        push rax
        mov rax, s_65
        push rax
        mov rax, 0
        push rax
        mov rax, f_echo
        push rax
        call f_put
        add rsp, 40
        call f_nl
        mov rax, s_66
        push rax
        call f_puts
        add rsp, 8
        mov rax, s_0
        push rax
        call f_say
        add rsp, 8
        mov rax, s_67
        push rax
        call f_puts
        add rsp, 8
        mov rbx, g_COUNT
        mov rax, qword [rbx]
        push rax
        call f_putn
        add rsp, 8
        mov rax, s_68
        push rax
        call f_say
        add rsp, 8
        call f_selftest
L114:
        mov rax, s_69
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
        jz L116
        jmp L115
L116:
        jmp L114
L115:
        mov rax, s_70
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
s_0: db 'x86-64', 0
s_1: db ': an object with no socket (show it, or read its meta).', 0
s_2: db 'Hello from an object of NinuxOS on ', 0
s_3: db '.', 0
s_4: db 'Primes below 100:', 0
s_5: db 'Fibonacci:', 0
s_6: db '1 + 2 + ... + 100 = ', 0
s_7: db 'Ten discs of Hanoi moved in ', 0
s_8: db ' moves.', 0
s_9: db 'functional objects', 0
s_10: db 'Its letters in order: [', 0
s_11: db ']', 0
s_12: db 'A word of this machine: ', 0
s_13: db ' bits. 7 * -6 = ', 0
s_14: db ', 1 << 12 = ', 0
s_15: db ', 30000 >> 3 = ', 0
s_16: db ', 30000 // 7 = ', 0
s_17: db ', 30000 % 7 = ', 0
s_18: db ', 12 ^ 7 = ', 0
s_19: db ', ~12 = ', 0
s_20: db '  ', 0
s_21: db 'Self-test: every program of the cabinet is called.', 0
s_22: db 'echo', 0
s_23: db 0
s_24: db 'help', 0
s_25: db 'list            the objects of the cabinet', 0
s_26: db 'show NAME       the DATA of an object, if it is a text', 0
s_27: db 'meta NAME       its META', 0
s_28: db 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_29: db 'selftest        every program called', 0
s_30: db 'off             the machine stops', 0
s_31: db 'list', 0
s_32: db 'selftest', 0
s_33: db 'off', 0
s_34: db 'show', 0
s_35: db 'meta', 0
s_36: db 'No such object in the cabinet.', 0
s_37: db 'name:', 0
s_38: db '  type:', 0
s_39: db '  what:', 0
s_40: db 'That object has no text as DATA (it is a program: type its name).', 0
s_41: db 'run', 0
s_42: db 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_43: db 'readme', 0
s_44: db 'text', 0
s_45: db 'what this is', 0
s_46: db 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_47: db 'rules', 0
s_48: db 'the rules of the system', 0
s_49: db 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_50: db 'hello', 0
s_51: db 'app', 0
s_52: db 'a greeting', 0
s_53: db 'primes', 0
s_54: db 'the primes below 100', 0
s_55: db 'fib', 0
s_56: db '23 numbers of Fibonacci', 0
s_57: db 'total', 0
s_58: db '1 + 2 + ... + 100', 0
s_59: db 'hanoi', 0
s_60: db 'ten discs moved, the moves counted', 0
s_61: db 'sort', 0
s_62: db 'the letters of a text put in order', 0
s_63: db 'bits', 0
s_64: db 'the word of this machine and its arithmetic', 0
s_65: db 'what was typed, said back', 0
s_66: db 'NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_67: db 'Cabinet: ', 0
s_68: db ' objects. Type ', 39, 'help', 39, '.', 0
s_69: db 'ninux> ', 0
s_70: db 'The machine stops.', 0
load_end:

section .bss
b_CAB: resb 640
b_LINE: resb 80
b_WORK: resb 32
g_COUNT: resb 8
g_MOVES: resb 8
boot_stack: resb 65536
boot_stack_top:
bss_end:
