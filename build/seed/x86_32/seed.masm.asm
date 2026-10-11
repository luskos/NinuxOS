; Seed.asmo for x86-32
; written by py2asm for many machines (pyton/py2many.py) for MASM (ml); to be linked to begin at 0x100000

.686p
.model flat
.code

mb_header:
        DD 01BADB002h, 010000h, 0E4514FFEh, mb_header, mb_header, load_end, bss_end, boot
boot:
        mov esp, OFFSET boot_stack_top
        call f___start
halted:
        hlt
        jmp halted
rt_putc:
        mov ecx, eax
rt_putc_wait:
        mov edx, 03FDh
        in al, dx
        test al, 32
        jz rt_putc_wait
        mov eax, ecx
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
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L2
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        call rt_putc
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+8], eax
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
        neg eax
        mov DWORD PTR [ebp+8], eax
L3:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L5
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L9
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L9:
        test eax, eax
        jz L8
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+12], eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+8], eax
        jmp L7
L8:
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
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
        mov DWORD PTR [ebp-4], eax
L10:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L11
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L10
L11:
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_length
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+8]
        mov DWORD PTR [ebp-8], eax
L12:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L14
        mov eax, 32
        call rt_putc
L13:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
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
        mov eax, OFFSET b_CAB
        push eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp+24]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+20]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+16]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+12]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, OFFSET g_COUNT
        mov DWORD PTR [ebx], eax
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L17:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L19
        mov eax, OFFSET b_CAB
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L20
        mov eax, DWORD PTR [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L20:
L18:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L22
        mov eax, DWORD PTR [ebp+12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_1
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L22:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_2
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_3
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
        mov eax, OFFSET s_4
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov DWORD PTR [ebp-4], eax
        mov eax, 100
        mov DWORD PTR [ebp-16], eax
L24:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L26
        mov eax, 2
        mov DWORD PTR [ebp-8], eax
        mov eax, 1
        mov DWORD PTR [ebp-12], eax
L27:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        imul eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
        test eax, eax
        jz L28
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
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
        mov DWORD PTR [ebp-12], eax
        jmp L28
L29:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L27
L28:
        mov eax, DWORD PTR [ebp-12]
        test eax, eax
        jz L31
        mov eax, 32
        call rt_putc
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_putn
        add esp, 4
L31:
L25:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_5
        push eax
        call f_puts
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
        mov eax, 23
        mov DWORD PTR [ebp-20], eax
L33:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L35
        mov eax, 32
        call rt_putc
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-8]
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-16]
        mov DWORD PTR [ebp-8], eax
L34:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
        mov eax, 101
        mov DWORD PTR [ebp-12], eax
L36:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L38
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L37:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L36
L38:
        mov eax, OFFSET s_6
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+20]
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
        mov eax, DWORD PTR [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_move
        add esp, 16
        mov ebx, OFFSET g_MOVES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, OFFSET g_MOVES
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp+16]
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
        mov ebx, OFFSET g_MOVES
        mov DWORD PTR [ebx], eax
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
        mov eax, OFFSET s_7
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_MOVES
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_8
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
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L41
        mov eax, OFFSET s_9
        mov DWORD PTR [ebp+8], eax
L41:
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_length
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 31
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L43
        mov eax, 31
        mov DWORD PTR [ebp-4], eax
L43:
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-20], eax
L45:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L47
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        pop ebx
        mov BYTE PTR [ebx], al
L46:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L45
L47:
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-24], eax
L48:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L50
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-28], eax
L51:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L53
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L54
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        mov DWORD PTR [ebp-16], eax
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, OFFSET b_WORK
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        mov BYTE PTR [ebx], al
L54:
L52:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L51
L53:
L49:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L48
L50:
        mov eax, OFFSET s_10
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_11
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
        mov DWORD PTR [ebp-4], eax
        mov eax, -6
        mov DWORD PTR [ebp-8], eax
        mov eax, 12
        mov DWORD PTR [ebp-12], eax
        mov eax, 07530h
        mov DWORD PTR [ebp-16], eax
        mov eax, OFFSET s_12
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_13
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        imul eax, ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_14
        push eax
        call f_puts
        add esp, 4
        mov eax, 1
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        mov ecx, eax
        mov eax, ebx
        shl eax, cl
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_15
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, OFFSET s_16
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_17
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        mov eax, edx
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_18
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        xor eax, ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_19
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        not eax
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_3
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
        mov eax, DWORD PTR [ebp+8]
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
f_free_place:
        push ebp
        mov ebp, esp
        mov eax, OFFSET b_SLOTS
        push eax
        mov ebx, OFFSET g_USED
        mov eax, DWORD PTR [ebx]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 15
        pop ebx
        add eax, ebx
        push eax
        mov eax, -16
        pop ebx
        and eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_room:
        push ebp
        mov ebp, esp
        mov eax, 040000h
        push eax
        mov eax, 0100h
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L56
        mov eax, OFFSET s_20
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L56:
        mov eax, OFFSET s_21
        push eax
        call f_puts
        add esp, 4
        call f_free_place
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET b_SLOTS
        push eax
        mov eax, 040000h
        pop ebx
        add eax, ebx
        push eax
        call f_free_place
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_23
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
f_hexin:
        push ebp
        mov ebp, esp
        sub esp, 16
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
L58:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L59
        call rt_getc
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L60
        jmp L58
L60:
        mov eax, -1
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L64
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 57
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L64:
        test eax, eax
        jz L62
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L63
L62:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 97
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L67
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 102
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L67:
        test eax, eax
        jz L65
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 87
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L66
L65:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L70
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 70
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L70:
        test eax, eax
        jz L68
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 55
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L69
L68:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 46
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L71
        mov eax, -1
        mov esp, ebp
        pop ebp
        ret
L71:
L69:
L66:
L63:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L73
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        imul eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
L73:
        jmp L58
L59:
        mov eax, DWORD PTR [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_load:
        push ebp
        mov ebp, esp
        sub esp, 28
        mov eax, 040000h
        push eax
        mov eax, 0100h
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L75
        call f_room
        mov esp, ebp
        pop ebp
        ret
L75:
        call f_free_place
        mov DWORD PTR [ebp-4], eax
        mov eax, 40
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET s_24
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
L77:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L78
        call f_hexin
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L79
        mov eax, OFFSET s_25
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L79:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L77
L78:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 79
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 77
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 2
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 83
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 3
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L81:
        mov DWORD PTR [ebp-24], eax
        mov eax, DWORD PTR [ebp-24]
        test eax, eax
        jz L82
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L82
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L82
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L82
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, OFFSET b_SLOTS
        push eax
        mov eax, 040000h
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
        test eax, eax
        jz L82
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L82:
        mov DWORD PTR [ebp-24], eax
L83:
        call f_hexin
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L85
        jmp L84
L85:
        mov eax, DWORD PTR [ebp-24]
        test eax, eax
        jz L89
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L89:
        test eax, eax
        jz L87
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        mov BYTE PTR [ebx], al
L87:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L83
L84:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L92
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L92:
        test eax, eax
        jz L90
        mov eax, OFFSET s_26
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L90:
L93:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L94
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L93
L94:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 24
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 28
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_put
        add esp, 20
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, OFFSET b_SLOTS
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov ebx, OFFSET g_USED
        mov DWORD PTR [ebx], eax
        mov eax, OFFSET s_27
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_28
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_29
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L95:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L97
        mov eax, OFFSET b_CAB
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET s_30
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 10
        push eax
        call f_pad
        add esp, 8
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 6
        push eax
        call f_pad
        add esp, 8
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_say
        add esp, 4
L96:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L95
L97:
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
        mov eax, OFFSET s_31
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L98:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L100
        mov eax, OFFSET b_CAB
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L103
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, OFFSET s_32
        push eax
        call f_same
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L103:
        test eax, eax
        jz L101
        mov eax, OFFSET s_30
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 8
        push eax
        call f_pad
        add esp, 8
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, OFFSET s_33
        push eax
        call f_run
        add esp, 8
L101:
L99:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L98
L100:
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
        mov DWORD PTR [ebp-4], eax
L104:
        call rt_getc
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L106
        jmp L104
L106:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L108
        jmp L105
L108:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L112
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L112:
        test eax, eax
        jz L110
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L113
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, 8
        call rt_putc
        mov eax, 32
        call rt_putc
        mov eax, 8
        call rt_putc
L113:
        jmp L104
L110:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L117
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L117:
        test eax, eax
        jz L115
        mov eax, OFFSET b_LINE
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-8]
        call rt_putc
L115:
        jmp L104
L105:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        call f_nl
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET b_LINE
        mov DWORD PTR [ebp-4], eax
L118:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L120
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L120:
        test eax, eax
        jz L119
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L118
L119:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L121
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L123:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L124
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L123
L124:
L121:
        mov eax, OFFSET b_LINE
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L125
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L125:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_34
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L127
        mov eax, OFFSET s_35
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_36
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_37
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_38
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_39
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_40
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_41
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_42
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L127:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_43
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L129
        call f_listing
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L129:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_44
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L131
        call f_selftest
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L131:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_45
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L133
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L133:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_46
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L135
        call f_room
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L135:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_47
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L137
        call f_load
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L137:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_48
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L141
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_49
        push eax
        call f_same
        add esp, 8
L141:
        test eax, eax
        jz L139
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_find
        add esp, 4
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L142
        mov eax, OFFSET s_50
        push eax
        call f_say
        add esp, 4
        jmp L143
L142:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_49
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L144
        mov eax, OFFSET s_51
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_52
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_53
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_say
        add esp, 4
        jmp L145
L144:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L146
        mov eax, OFFSET s_54
        push eax
        call f_say
        add esp, 4
        jmp L147
L146:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_say
        add esp, 4
L147:
L145:
L143:
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L139:
        mov eax, OFFSET b_LINE
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_55
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L148
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-8], eax
L150:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L152
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L152:
        test eax, eax
        jz L151
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L150
L151:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L153
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L153:
L148:
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_find
        add esp, 4
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L155
        mov eax, OFFSET s_56
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L155:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_57
        push eax
        mov eax, OFFSET s_58
        push eax
        mov eax, OFFSET s_59
        push eax
        mov eax, OFFSET s_60
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_61
        push eax
        mov eax, OFFSET s_58
        push eax
        mov eax, OFFSET s_62
        push eax
        mov eax, OFFSET s_63
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_64
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_66
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_67
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_68
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_69
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_70
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_71
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_72
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_total
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_73
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_74
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_75
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_76
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_77
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_78
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_32
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, OFFSET s_79
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_echo
        push eax
        call f_put
        add esp, 20
        call f_nl
        mov eax, OFFSET s_80
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_81
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_82
        push eax
        call f_say
        add esp, 4
        call f_selftest
L157:
        mov eax, OFFSET s_83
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
        jz L159
        jmp L158
L159:
        jmp L157
L158:
        mov eax, OFFSET s_84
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
s_0 DB 'x86-32', 0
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
s_20 DB 'This machine runs code only from where nothing can be written: no object can come later.', 0
s_21 DB 'An object that comes now is to lie at ', 0
s_22 DB '; ', 0
s_23 DB ' bytes are free.', 0
s_24 DB 'Send the object: two hex letters a byte, a full stop after the last.', 0
s_25 DB 'That was too short to be an object.', 0
s_26 DB 'Not taken: not an object made for this machine and this place (ask `room`), or the cabinet is full.', 0
s_27 DB 'Taken into the cabinet: ', 0
s_28 DB ', ', 0
s_29 DB ' bytes.', 0
s_30 DB '  ', 0
s_31 DB 'Self-test: every program of the cabinet is called.', 0
s_32 DB 'echo', 0
s_33 DB 0
s_34 DB 'help', 0
s_35 DB 'list            the objects of the cabinet', 0
s_36 DB 'show NAME       the DATA of an object, if it is a text', 0
s_37 DB 'meta NAME       its META', 0
s_38 DB 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_39 DB 'selftest        every program called', 0
s_40 DB 'room            where an object that comes later is to lie', 0
s_41 DB 'load            an object taken from the serial line into the cabinet', 0
s_42 DB 'off             the machine stops', 0
s_43 DB 'list', 0
s_44 DB 'selftest', 0
s_45 DB 'off', 0
s_46 DB 'room', 0
s_47 DB 'load', 0
s_48 DB 'show', 0
s_49 DB 'meta', 0
s_50 DB 'No such object in the cabinet.', 0
s_51 DB 'name:', 0
s_52 DB '  type:', 0
s_53 DB '  what:', 0
s_54 DB 'That object has no text as DATA (it is a program: type its name).', 0
s_55 DB 'run', 0
s_56 DB 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_57 DB 'readme', 0
s_58 DB 'text', 0
s_59 DB 'what this is', 0
s_60 DB 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_61 DB 'rules', 0
s_62 DB 'the rules of the system', 0
s_63 DB 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_64 DB 'hello', 0
s_65 DB 'app', 0
s_66 DB 'a greeting', 0
s_67 DB 'primes', 0
s_68 DB 'the primes below 100', 0
s_69 DB 'fib', 0
s_70 DB '23 numbers of Fibonacci', 0
s_71 DB 'total', 0
s_72 DB '1 + 2 + ... + 100', 0
s_73 DB 'hanoi', 0
s_74 DB 'ten discs moved, the moves counted', 0
s_75 DB 'sort', 0
s_76 DB 'the letters of a text put in order', 0
s_77 DB 'bits', 0
s_78 DB 'the word of this machine and its arithmetic', 0
s_79 DB 'what was typed, said back', 0
s_80 DB 'NinuxOS seed 0.2 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_81 DB 'Cabinet: ', 0
s_82 DB ' objects. Type ', 39, 'help', 39, '.', 0
s_83 DB 'ninux> ', 0
s_84 DB 'The machine stops.', 0
load_end:

.data?
b_CAB DB 320 DUP (?)
b_LINE DB 80 DUP (?)
b_WORK DB 32 DUP (?)
b_SLOTS DB 262144 DUP (?)
g_COUNT DB 4 DUP (?)
g_MOVES DB 4 DUP (?)
g_USED DB 4 DUP (?)
boot_stack DB 65536 DUP (?)
boot_stack_top:
bss_end:
END
