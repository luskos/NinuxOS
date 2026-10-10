# Seed.asmo for x86-32
# written by py2asm for many machines (pyton/py2many.py) for GNU as, Intel syntax; to be linked with -Ttext=0x100000 and written out as a flat binary

.intel_syntax noprefix
.code32
.text
.globl boot

mb_header:
        .long 0x1BADB002, 0x10000, 0xE4514FFE, mb_header, mb_header, load_end, bss_end, boot
boot:
        mov esp, OFFSET boot_stack_top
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
        mov eax, 0x7530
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
f_listing:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L56:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L58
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
        mov eax, OFFSET s_20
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
L57:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_21
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L59:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L61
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
        jz L64
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, OFFSET s_22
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
        mov eax, OFFSET s_20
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
        mov eax, OFFSET s_23
        push eax
        call f_run
        add esp, 8
L62:
L60:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov DWORD PTR [ebp-4], eax
L65:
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
        jz L67
        jmp L65
L67:
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L73
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L73:
        test eax, eax
        jz L71
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L74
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
L74:
        jmp L65
L71:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L78
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L78:
        test eax, eax
        jz L76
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
L76:
        jmp L65
L66:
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
L79:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L81
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L81:
        test eax, eax
        jz L80
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L79
L80:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L82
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
L84:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L85
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L84
L85:
L82:
        mov eax, OFFSET b_LINE
        movzx eax, BYTE PTR [eax]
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_24
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L88
        mov eax, OFFSET s_25
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_26
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_27
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_28
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_29
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_30
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L88:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_31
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_32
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_33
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_34
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L98
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_35
        push eax
        call f_same
        add esp, 8
L98:
        test eax, eax
        jz L96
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
        jz L99
        mov eax, OFFSET s_36
        push eax
        call f_say
        add esp, 4
        jmp L100
L99:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_35
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L101
        mov eax, OFFSET s_37
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_38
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
        mov eax, OFFSET s_39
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
        jmp L102
L101:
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
        jz L103
        mov eax, OFFSET s_40
        push eax
        call f_say
        add esp, 4
        jmp L104
L103:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, OFFSET b_LINE
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_41
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L105
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-8], eax
L107:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L109
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L109:
        test eax, eax
        jz L108
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L107
L108:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L110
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
L110:
L105:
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
        jz L112
        mov eax, OFFSET s_42
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L112:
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
        mov eax, OFFSET s_43
        push eax
        mov eax, OFFSET s_44
        push eax
        mov eax, OFFSET s_45
        push eax
        mov eax, OFFSET s_46
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_47
        push eax
        mov eax, OFFSET s_44
        push eax
        mov eax, OFFSET s_48
        push eax
        mov eax, OFFSET s_49
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_50
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_52
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_53
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_54
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_55
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_56
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_57
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_58
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_total
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_59
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_60
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_61
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_62
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_63
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_64
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_22
        push eax
        mov eax, OFFSET s_51
        push eax
        mov eax, OFFSET s_65
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_echo
        push eax
        call f_put
        add esp, 20
        call f_nl
        mov eax, OFFSET s_66
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_67
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_68
        push eax
        call f_say
        add esp, 4
        call f_selftest
L114:
        mov eax, OFFSET s_69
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
        mov eax, OFFSET s_70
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
        .ascii "  "
        .byte 0
s_21:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_22:
        .ascii "echo"
        .byte 0
s_23:
        .byte 0
s_24:
        .ascii "help"
        .byte 0
s_25:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_26:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_27:
        .ascii "meta NAME       its META"
        .byte 0
s_28:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_29:
        .ascii "selftest        every program called"
        .byte 0
s_30:
        .ascii "off             the machine stops"
        .byte 0
s_31:
        .ascii "list"
        .byte 0
s_32:
        .ascii "selftest"
        .byte 0
s_33:
        .ascii "off"
        .byte 0
s_34:
        .ascii "show"
        .byte 0
s_35:
        .ascii "meta"
        .byte 0
s_36:
        .ascii "No such object in the cabinet."
        .byte 0
s_37:
        .ascii "name:"
        .byte 0
s_38:
        .ascii "  type:"
        .byte 0
s_39:
        .ascii "  what:"
        .byte 0
s_40:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_41:
        .ascii "run"
        .byte 0
s_42:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_43:
        .ascii "readme"
        .byte 0
s_44:
        .ascii "text"
        .byte 0
s_45:
        .ascii "what this is"
        .byte 0
s_46:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_47:
        .ascii "rules"
        .byte 0
s_48:
        .ascii "the rules of the system"
        .byte 0
s_49:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_50:
        .ascii "hello"
        .byte 0
s_51:
        .ascii "app"
        .byte 0
s_52:
        .ascii "a greeting"
        .byte 0
s_53:
        .ascii "primes"
        .byte 0
s_54:
        .ascii "the primes below 100"
        .byte 0
s_55:
        .ascii "fib"
        .byte 0
s_56:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_57:
        .ascii "total"
        .byte 0
s_58:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_59:
        .ascii "hanoi"
        .byte 0
s_60:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_61:
        .ascii "sort"
        .byte 0
s_62:
        .ascii "the letters of a text put in order"
        .byte 0
s_63:
        .ascii "bits"
        .byte 0
s_64:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_65:
        .ascii "what was typed, said back"
        .byte 0
s_66:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_67:
        .ascii "Cabinet: "
        .byte 0
s_68:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_69:
        .ascii "ninux> "
        .byte 0
s_70:
        .ascii "The machine stops."
        .byte 0
load_end:

.bss
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 4
g_MOVES: .skip 4
boot_stack: .skip 65536
boot_stack_top:
bss_end:
