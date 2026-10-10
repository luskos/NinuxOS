; Seed.asmo for x86-64
; written by py2asm for many machines (pyton/py2many.py) for MASM (ml64); to be linked to begin at 0x100000

.code

mb_header:
        DD 01BADB002h, 010000h, 0E4514FFEh, mb_header, mb_header, load_end, bss_end, boot
boot:
        ; to long mode: page tables for the first gigabyte, then 64 bits
        DB 250, 191, 0, 0, 1, 0, 49, 192, 185, 0, 12, 0, 0, 243, 171, 199
        DB 5, 0, 0, 1, 0, 3, 16, 1, 0, 199, 5, 0, 16, 1, 0, 3
        DB 32, 1, 0, 191, 0, 32, 1, 0, 184, 131, 0, 0, 0, 185, 0, 2
        DB 0, 0, 137, 7, 199, 71, 4, 0, 0, 0, 0, 5, 0, 0, 32, 0
        DB 131, 199, 8, 226, 237, 184, 0, 0, 1, 0, 15, 34, 216, 15, 32, 224
        DB 131, 200, 32, 15, 34, 224, 185, 128, 0, 0, 192, 15, 50, 13, 0, 1
        DB 0, 0, 15, 48, 15, 32, 192, 13, 1, 0, 0, 128, 15, 34, 192, 15
        DB 1, 21, 184, 0, 16, 0, 234, 190, 0, 16, 0, 8, 0, 144, 144, 144
        DB 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 154, 32, 0
        DB 0, 0, 0, 0, 0, 146, 0, 0, 23, 0, 160, 0, 16, 0, 49, 192
        DB 142, 216, 142, 192, 142, 208, 144, 144, 144, 144, 144, 144, 144, 144, 144, 144
        mov rsp, OFFSET boot_stack_top
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        mov rcx, rax
rt_putc_wait:
        mov edx, 03FDh
        in al, dx
        test al, 32
        jz rt_putc_wait
        mov rax, rcx
        mov edx, 03F8h
        out dx, al
        ret
rt_getc:
        mov edx, 03FDh
        in al, dx
        test al, 1
        jz rt_getc_none
        mov edx, 03F8h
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
        mov rbx, OFFSET g_COUNT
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
        mov rax, OFFSET b_CAB
        push rax
        mov rbx, OFFSET g_COUNT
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
        mov rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rbx, OFFSET g_COUNT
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
        mov rbx, OFFSET g_COUNT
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
        mov rax, OFFSET b_CAB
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
        mov rax, OFFSET s_1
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
        mov rax, OFFSET s_2
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET s_0
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET s_3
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
        mov rax, OFFSET s_4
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
        mov rax, OFFSET s_5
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
        mov rax, OFFSET s_6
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
        mov rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rbx, OFFSET g_MOVES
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
        mov rbx, OFFSET g_MOVES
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
        mov rax, OFFSET s_7
        push rax
        call f_puts
        add rsp, 8
        mov rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        mov rax, OFFSET s_8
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
        mov rax, OFFSET s_9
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
        mov rax, OFFSET b_WORK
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
        mov rax, OFFSET b_WORK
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
        mov rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, OFFSET b_WORK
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
        mov rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        mov QWORD PTR [rbp-32], rax
        mov rax, OFFSET b_WORK
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        push rax
        mov rax, OFFSET b_WORK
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
        mov rax, OFFSET b_WORK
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
        mov rax, OFFSET s_10
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET b_WORK
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET s_11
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
        mov rax, 07530h
        mov QWORD PTR [rbp-32], rax
        mov rax, OFFSET s_12
        push rax
        call f_puts
        add rsp, 8
        mov rax, 64
        push rax
        call f_putn
        add rsp, 8
        mov rax, OFFSET s_13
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
        mov rax, OFFSET s_14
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
        mov rax, OFFSET s_15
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
        mov rax, OFFSET s_16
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
        mov rax, OFFSET s_17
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
        mov rax, OFFSET s_18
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
        mov rax, OFFSET s_19
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        not rax
        push rax
        call f_putn
        add rsp, 8
        mov rax, OFFSET s_3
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
f_listing:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L56:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L58
        mov rax, OFFSET b_CAB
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
        mov rax, OFFSET s_20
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
L57:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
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
        mov rax, OFFSET s_21
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L59:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L61
        mov rax, OFFSET b_CAB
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
        jz L64
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, OFFSET s_22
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
        mov rax, OFFSET s_20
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
        mov rax, OFFSET s_23
        push rax
        call f_run
        add rsp, 16
L62:
L60:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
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
        mov QWORD PTR [rbp-8], rax
L65:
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
        jz L67
        jmp L65
L67:
        mov rax, QWORD PTR [rbp-16]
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
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L73
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 127
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L73:
        test rax, rax
        jz L71
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L74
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
L74:
        jmp L65
L71:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L78
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 78
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L78:
        test rax, rax
        jz L76
        mov rax, OFFSET b_LINE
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
L76:
        jmp L65
L66:
        mov rax, OFFSET b_LINE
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
        mov rax, OFFSET b_LINE
        mov QWORD PTR [rbp-8], rax
L79:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L81
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L81:
        test rax, rax
        jz L80
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L79
L80:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L82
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
L84:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L85
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L84
L85:
L82:
        mov rax, OFFSET b_LINE
        movzx rax, BYTE PTR [rax]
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
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_24
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L88
        mov rax, OFFSET s_25
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_26
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_27
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_28
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_29
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_30
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L88:
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_31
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
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_32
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
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_33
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
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_34
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jnz L98
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_35
        push rax
        call f_same
        add rsp, 16
L98:
        test rax, rax
        jz L96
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
        jz L99
        mov rax, OFFSET s_36
        push rax
        call f_say
        add rsp, 8
        jmp L100
L99:
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_35
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L101
        mov rax, OFFSET s_37
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET s_38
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
        mov rax, OFFSET s_39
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
        jmp L102
L101:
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
        jz L103
        mov rax, OFFSET s_40
        push rax
        call f_say
        add rsp, 8
        jmp L104
L103:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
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
        mov rax, OFFSET b_LINE
        mov QWORD PTR [rbp-16], rax
        mov rax, OFFSET b_LINE
        push rax
        mov rax, OFFSET s_41
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L105
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-16], rax
L107:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L109
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L109:
        test rax, rax
        jz L108
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L107
L108:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L110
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
L110:
L105:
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
        jz L112
        mov rax, OFFSET s_42
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L112:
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
        mov rax, OFFSET s_43
        push rax
        mov rax, OFFSET s_44
        push rax
        mov rax, OFFSET s_45
        push rax
        mov rax, OFFSET s_46
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_47
        push rax
        mov rax, OFFSET s_44
        push rax
        mov rax, OFFSET s_48
        push rax
        mov rax, OFFSET s_49
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_50
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_52
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_hello
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_53
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_54
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_primes
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_55
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_56
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_fib
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_57
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_58
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_total
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_59
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_60
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_hanoi
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_61
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_62
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_sort
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_63
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_64
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_bits
        push rax
        call f_put
        add rsp, 40
        mov rax, OFFSET s_22
        push rax
        mov rax, OFFSET s_51
        push rax
        mov rax, OFFSET s_65
        push rax
        mov rax, 0
        push rax
        mov rax, OFFSET f_echo
        push rax
        call f_put
        add rsp, 40
        call f_nl
        mov rax, OFFSET s_66
        push rax
        call f_puts
        add rsp, 8
        mov rax, OFFSET s_0
        push rax
        call f_say
        add rsp, 8
        mov rax, OFFSET s_67
        push rax
        call f_puts
        add rsp, 8
        mov rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        mov rax, OFFSET s_68
        push rax
        call f_say
        add rsp, 8
        call f_selftest
L114:
        mov rax, OFFSET s_69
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
        mov rax, OFFSET s_70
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
s_0 DB 'x86-64', 0
s_1 DB ': an object with no socket (show it, or read its meta).', 0
s_2 DB 'Hello from an object of NinuxOS on ', 0
s_3 DB '.', 0
s_4 DB 'Primes below 100:', 0
s_5 DB 'Fibonacci:', 0
s_6 DB '1 + 2 + ... + 100 = ', 0
s_7 DB 'Ten discs of Hanoi moved in ', 0
s_8 DB ' moves.', 0
s_9 DB 'functional objects', 0
s_10 DB 'Its letters in order: [', 0
s_11 DB ']', 0
s_12 DB 'A word of this machine: ', 0
s_13 DB ' bits. 7 * -6 = ', 0
s_14 DB ', 1 << 12 = ', 0
s_15 DB ', 30000 >> 3 = ', 0
s_16 DB ', 30000 // 7 = ', 0
s_17 DB ', 30000 % 7 = ', 0
s_18 DB ', 12 ^ 7 = ', 0
s_19 DB ', ~12 = ', 0
s_20 DB '  ', 0
s_21 DB 'Self-test: every program of the cabinet is called.', 0
s_22 DB 'echo', 0
s_23 DB 0
s_24 DB 'help', 0
s_25 DB 'list            the objects of the cabinet', 0
s_26 DB 'show NAME       the DATA of an object, if it is a text', 0
s_27 DB 'meta NAME       its META', 0
s_28 DB 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_29 DB 'selftest        every program called', 0
s_30 DB 'off             the machine stops', 0
s_31 DB 'list', 0
s_32 DB 'selftest', 0
s_33 DB 'off', 0
s_34 DB 'show', 0
s_35 DB 'meta', 0
s_36 DB 'No such object in the cabinet.', 0
s_37 DB 'name:', 0
s_38 DB '  type:', 0
s_39 DB '  what:', 0
s_40 DB 'That object has no text as DATA (it is a program: type its name).', 0
s_41 DB 'run', 0
s_42 DB 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_43 DB 'readme', 0
s_44 DB 'text', 0
s_45 DB 'what this is', 0
s_46 DB 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_47 DB 'rules', 0
s_48 DB 'the rules of the system', 0
s_49 DB 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_50 DB 'hello', 0
s_51 DB 'app', 0
s_52 DB 'a greeting', 0
s_53 DB 'primes', 0
s_54 DB 'the primes below 100', 0
s_55 DB 'fib', 0
s_56 DB '23 numbers of Fibonacci', 0
s_57 DB 'total', 0
s_58 DB '1 + 2 + ... + 100', 0
s_59 DB 'hanoi', 0
s_60 DB 'ten discs moved, the moves counted', 0
s_61 DB 'sort', 0
s_62 DB 'the letters of a text put in order', 0
s_63 DB 'bits', 0
s_64 DB 'the word of this machine and its arithmetic', 0
s_65 DB 'what was typed, said back', 0
s_66 DB 'NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_67 DB 'Cabinet: ', 0
s_68 DB ' objects. Type ', 39, 'help', 39, '.', 0
s_69 DB 'ninux> ', 0
s_70 DB 'The machine stops.', 0
load_end:

.data?
b_CAB DB 640 DUP (?)
b_LINE DB 80 DUP (?)
b_WORK DB 32 DUP (?)
g_COUNT DB 8 DUP (?)
g_MOVES DB 8 DUP (?)
boot_stack DB 65536 DUP (?)
boot_stack_top:
bss_end:
END
