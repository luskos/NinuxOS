; Seed.asmo for x86-32
; written by py2asm for many machines (pyton/py2many.py) for NASM:  nasm -f bin seed.nasm.asm -o seed.bin

bits 32
org 0x100000
section .text

mb_header:
        dd 0x1BADB002, 0x10000, 0xE4514FFE, mb_header, mb_header, load_end, bss_end, boot
boot:
        mov esp, boot_stack_top
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        mov ecx, eax
rt_putc_wait:
        mov edx, 0x3FD
        in al, dx
        test al, 32
        jz rt_putc_wait
        mov eax, ecx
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
        movzx eax, al
        ret
rt_getc_none:
        mov eax, -1
        ret
f___start:
        push ebp
        mov ebp, esp
        call f_main
        jmp halted
f_puts:
        push ebp
        mov ebp, esp
L1:
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L2
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        call rt_putc
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp+8], eax
        jmp L1
L2:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_nl:
        push ebp
        mov ebp, esp
        mov eax, 13
        call rt_putc
        mov eax, 10
        call rt_putc
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_say:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        call f_puts
        add esp, 4
        call f_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_putn:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L3
        mov eax, 45
        call rt_putc
        mov eax, dword [ebp+8]
        neg eax
        mov dword [ebp+8], eax
L3:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L5
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        push eax
        call f_putn
        add esp, 4
L5:
        mov eax, 48
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        mov eax, edx
        pop ebx
        add eax, ebx
        call rt_putc
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_same:
        push ebp
        mov ebp, esp
L7:
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L9
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L9:
        test eax, eax
        jz L8
        mov eax, dword [ebp+12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp+12], eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp+8], eax
        jmp L7
L8:
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_length:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, 0
        mov dword [ebp-4], eax
L10:
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L11
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L10
L11:
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_pad:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, dword [ebp+12]
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp+12]
        push eax
        call f_length
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp+8]
        mov dword [ebp-8], eax
L12:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L14
        mov eax, 32
        call rt_putc
L13:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L12
L14:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_put:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L15
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L15:
        mov eax, b_CAB
        push eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp+24]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+16]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+12]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, g_COUNT
        mov dword [ebx], eax
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_find:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L17:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L19
        mov eax, b_CAB
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+8]
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L20
        mov eax, dword [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L20:
L18:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L17
L19:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_run:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+12]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L22
        mov eax, dword [ebp+12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_1
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L22:
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        call eax
        add esp, 4
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_hello:
        push ebp
        mov ebp, esp
        mov eax, s_2
        push eax
        call f_puts
        add esp, 4
        mov eax, s_0
        push eax
        call f_puts
        add esp, 4
        mov eax, s_3
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_primes:
        push ebp
        mov ebp, esp
        sub esp, 16
        mov eax, s_4
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov dword [ebp-4], eax
        mov eax, 100
        mov dword [ebp-16], eax
L24:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L26
        mov eax, 2
        mov dword [ebp-8], eax
        mov eax, 1
        mov dword [ebp-12], eax
L27:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        imul eax, ebx
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
        test eax, eax
        jz L28
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        mov eax, edx
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L29
        mov eax, 0
        mov dword [ebp-12], eax
        jmp L28
L29:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L27
L28:
        mov eax, dword [ebp-12]
        test eax, eax
        jz L31
        mov eax, 32
        call rt_putc
        mov eax, dword [ebp-4]
        push eax
        call f_putn
        add esp, 4
L31:
L25:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L24
L26:
        call f_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_fib:
        push ebp
        mov ebp, esp
        sub esp, 20
        mov eax, s_5
        push eax
        call f_puts
        add esp, 4
        mov eax, 0
        mov dword [ebp-4], eax
        mov eax, 1
        mov dword [ebp-8], eax
        mov eax, 0
        mov dword [ebp-12], eax
        mov eax, 23
        mov dword [ebp-20], eax
L33:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L35
        mov eax, 32
        call rt_putc
        mov eax, dword [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        mov eax, dword [ebp-8]
        mov dword [ebp-4], eax
        mov eax, dword [ebp-16]
        mov dword [ebp-8], eax
L34:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L33
L35:
        call f_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_total:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov dword [ebp-4], eax
        mov eax, 1
        mov dword [ebp-8], eax
        mov eax, 101
        mov dword [ebp-12], eax
L36:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L38
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L37:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L36
L38:
        mov eax, s_6
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        call f_putn
        add esp, 4
        call f_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_move:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+20]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L39
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L39:
        mov eax, dword [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp+12]
        push eax
        call f_move
        add esp, 16
        mov ebx, g_MOVES
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, g_MOVES
        mov dword [ebx], eax
        mov eax, dword [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp+16]
        push eax
        call f_move
        add esp, 16
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_hanoi:
        push ebp
        mov ebp, esp
        mov eax, 0
        mov ebx, g_MOVES
        mov dword [ebx], eax
        mov eax, 10
        push eax
        mov eax, 1
        push eax
        mov eax, 3
        push eax
        mov eax, 2
        push eax
        call f_move
        add esp, 16
        mov eax, s_7
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_MOVES
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_8
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_sort:
        push ebp
        mov ebp, esp
        sub esp, 28
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L41
        mov eax, s_9
        mov dword [ebp+8], eax
L41:
        mov eax, dword [ebp+8]
        push eax
        call f_length
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 31
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L43
        mov eax, 31
        mov dword [ebp-4], eax
L43:
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-20], eax
L45:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L47
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        pop ebx
        mov byte [ebx], al
L46:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L45
L47:
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov byte [ebx], al
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-24], eax
L48:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L50
        mov eax, 0
        mov dword [ebp-12], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-28], eax
L51:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L53
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L54
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        mov dword [ebp-16], eax
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        pop ebx
        mov byte [ebx], al
        mov eax, b_WORK
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        mov byte [ebx], al
L54:
L52:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L51
L53:
L49:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L48
L50:
        mov eax, s_10
        push eax
        call f_puts
        add esp, 4
        mov eax, b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, s_11
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_bits:
        push ebp
        mov ebp, esp
        sub esp, 16
        mov eax, 7
        mov dword [ebp-4], eax
        mov eax, -6
        mov dword [ebp-8], eax
        mov eax, 12
        mov dword [ebp-12], eax
        mov eax, 0x7530
        mov dword [ebp-16], eax
        mov eax, s_12
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, s_13
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        imul eax, ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, s_14
        push eax
        call f_puts
        add esp, 4
        mov eax, 1
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        mov ecx, eax
        mov eax, ebx
        shl eax, cl
        push eax
        call f_putn
        add esp, 4
        mov eax, s_15
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 9
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        mov ecx, eax
        mov eax, ebx
        sar eax, cl
        push eax
        call f_putn
        add esp, 4
        mov eax, s_16
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, s_17
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        mov eax, edx
        push eax
        call f_putn
        add esp, 4
        mov eax, s_18
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        xor eax, ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, s_19
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        not eax
        push eax
        call f_putn
        add esp, 4
        mov eax, s_3
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_echo:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_listing:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L56:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L58
        mov eax, b_CAB
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        mov eax, s_20
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, 10
        push eax
        call f_pad
        add esp, 8
        mov eax, dword [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 6
        push eax
        call f_pad
        add esp, 8
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_say
        add esp, 4
L57:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L56
L58:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_selftest:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, s_21
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L59:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L61
        mov eax, b_CAB
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L64
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, s_22
        push eax
        call f_same
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L64:
        test eax, eax
        jz L62
        mov eax, s_20
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, 8
        push eax
        call f_pad
        add esp, 8
        mov eax, dword [ebp-8]
        push eax
        mov eax, s_23
        push eax
        call f_run
        add esp, 8
L62:
L60:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L59
L61:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_readline:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, 0
        mov dword [ebp-4], eax
L65:
        call rt_getc
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L67
        jmp L65
L67:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L69
        jmp L66
L69:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L73
        mov eax, dword [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L73:
        test eax, eax
        jz L71
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L74
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-4], eax
        mov eax, 8
        call rt_putc
        mov eax, 32
        call rt_putc
        mov eax, 8
        call rt_putc
L74:
        jmp L65
L71:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L78
        mov eax, dword [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L78:
        test eax, eax
        jz L76
        mov eax, b_LINE
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        mov byte [ebx], al
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, dword [ebp-8]
        call rt_putc
L76:
        jmp L65
L66:
        mov eax, b_LINE
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov byte [ebx], al
        call f_nl
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_command:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, b_LINE
        mov dword [ebp-4], eax
L79:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L81:
        test eax, eax
        jz L80
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L79
L80:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L82
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        mov byte [ebx], al
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L84:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L85
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L84
L85:
L82:
        mov eax, b_LINE
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L86
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L86:
        mov eax, b_LINE
        push eax
        mov eax, s_24
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L88
        mov eax, s_25
        push eax
        call f_say
        add esp, 4
        mov eax, s_26
        push eax
        call f_say
        add esp, 4
        mov eax, s_27
        push eax
        call f_say
        add esp, 4
        mov eax, s_28
        push eax
        call f_say
        add esp, 4
        mov eax, s_29
        push eax
        call f_say
        add esp, 4
        mov eax, s_30
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L88:
        mov eax, b_LINE
        push eax
        mov eax, s_31
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L90
        call f_listing
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L90:
        mov eax, b_LINE
        push eax
        mov eax, s_32
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L92
        call f_selftest
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L92:
        mov eax, b_LINE
        push eax
        mov eax, s_33
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L94
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L94:
        mov eax, b_LINE
        push eax
        mov eax, s_34
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L98
        mov eax, b_LINE
        push eax
        mov eax, s_35
        push eax
        call f_same
        add esp, 8
L98:
        test eax, eax
        jz L96
        mov eax, dword [ebp-4]
        push eax
        call f_find
        add esp, 4
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L99
        mov eax, s_36
        push eax
        call f_say
        add esp, 4
        jmp L100
L99:
        mov eax, b_LINE
        push eax
        mov eax, s_35
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L101
        mov eax, s_37
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_38
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_39
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_say
        add esp, 4
        jmp L102
L101:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L103
        mov eax, s_40
        push eax
        call f_say
        add esp, 4
        jmp L104
L103:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_say
        add esp, 4
L104:
L102:
L100:
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L96:
        mov eax, b_LINE
        mov dword [ebp-8], eax
        mov eax, b_LINE
        push eax
        mov eax, s_41
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L105
        mov eax, dword [ebp-4]
        mov dword [ebp-8], eax
L107:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L109
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L109:
        test eax, eax
        jz L108
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L107
L108:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L110
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        mov byte [ebx], al
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L110:
L105:
        mov eax, dword [ebp-8]
        push eax
        call f_find
        add esp, 4
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L112
        mov eax, s_42
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L112:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_run
        add esp, 8
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_main:
        push ebp
        mov ebp, esp
        mov eax, s_43
        push eax
        mov eax, s_44
        push eax
        mov eax, s_45
        push eax
        mov eax, s_46
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_47
        push eax
        mov eax, s_44
        push eax
        mov eax, s_48
        push eax
        mov eax, s_49
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_50
        push eax
        mov eax, s_51
        push eax
        mov eax, s_52
        push eax
        mov eax, 0
        push eax
        mov eax, f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, s_53
        push eax
        mov eax, s_51
        push eax
        mov eax, s_54
        push eax
        mov eax, 0
        push eax
        mov eax, f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, s_55
        push eax
        mov eax, s_51
        push eax
        mov eax, s_56
        push eax
        mov eax, 0
        push eax
        mov eax, f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, s_57
        push eax
        mov eax, s_51
        push eax
        mov eax, s_58
        push eax
        mov eax, 0
        push eax
        mov eax, f_total
        push eax
        call f_put
        add esp, 20
        mov eax, s_59
        push eax
        mov eax, s_51
        push eax
        mov eax, s_60
        push eax
        mov eax, 0
        push eax
        mov eax, f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, s_61
        push eax
        mov eax, s_51
        push eax
        mov eax, s_62
        push eax
        mov eax, 0
        push eax
        mov eax, f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, s_63
        push eax
        mov eax, s_51
        push eax
        mov eax, s_64
        push eax
        mov eax, 0
        push eax
        mov eax, f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, s_22
        push eax
        mov eax, s_51
        push eax
        mov eax, s_65
        push eax
        mov eax, 0
        push eax
        mov eax, f_echo
        push eax
        call f_put
        add esp, 20
        call f_nl
        mov eax, s_66
        push eax
        call f_puts
        add esp, 4
        mov eax, s_0
        push eax
        call f_say
        add esp, 4
        mov eax, s_67
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_68
        push eax
        call f_say
        add esp, 4
        call f_selftest
L114:
        mov eax, s_69
        push eax
        call f_puts
        add esp, 4
        call f_readline
        call f_command
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L116
        jmp L115
L116:
        jmp L114
L115:
        mov eax, s_70
        push eax
        call f_say
        add esp, 4
        jmp halted
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
s_0: db 'x86-32', 0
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
b_CAB: resb 320
b_LINE: resb 80
b_WORK: resb 32
g_COUNT: resb 4
g_MOVES: resb 4
boot_stack: resb 65536
boot_stack_top:
bss_end:
