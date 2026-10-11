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
        mov eax, 2
        mov ebx, g_OWNER
        mov dword [ebx], eax
        call f_main
        jmp halted
f_tm_puts:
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
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_putn:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L3
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        push eax
        call f_tm_putn
        add esp, 4
L3:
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
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_nl:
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
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_head:
        push ebp
        mov ebp, esp
        mov eax, 32
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_seal:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, 0x5B4E
        pop ebx
        xor eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_write:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+24]
        push eax
        mov eax, 0x5B4E
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+16]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+12]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+24]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 0x5D4E
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+24]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_fill:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, 0
        mov dword [ebp-4], eax
        mov eax, dword [ebp+12]
        mov dword [ebp-8], eax
L5:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L7
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov byte [ebx], al
L6:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L5
L7:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_start:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+12]
        push eax
        mov eax, 15
        pop ebx
        add eax, ebx
        push eax
        mov eax, -16
        pop ebx
        and eax, ebx
        mov ebx, g_TM_FROM
        mov dword [ebx], eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 16
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, -16
        pop ebx
        and eax, ebx
        mov ebx, g_TM_BYTES
        mov dword [ebx], eax
        mov eax, 0
        mov ebx, g_TM_FAULTS
        mov dword [ebx], eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0x100
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L8
        mov eax, 0
        mov ebx, g_TM_BYTES
        mov dword [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L8:
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 229
        push eax
        call f_tm_fill
        add esp, 12
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_tm_write
        add esp, 20
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_inside:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        call f_tm_head
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_holds:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_head
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_sound:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-4], eax
        mov eax, dword [ebp+8]
        mov eax, dword [eax]
        push eax
        mov eax, 0x5B4E
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L12
        mov eax, dword [ebp+8]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+8]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L12:
        test eax, eax
        jz L10
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L10:
        mov eax, dword [ebp-4]
        push eax
        call f_tm_head
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L15
        mov eax, dword [ebp-4]
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
L15:
        test eax, eax
        jz L13
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L13:
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L16
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0x5D4E
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L16:
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_next:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        call f_tm_sound
        add esp, 4
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L19
        mov eax, dword [ebp+8]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+8]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L19:
        test eax, eax
        jz L17
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L17:
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        add eax, ebx
        mov dword [ebp+8], eax
        mov eax, dword [ebp+8]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L20
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L20:
        mov eax, dword [ebp+8]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_find:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L22
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L22:
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-4], eax
L24:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L25
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L28
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L28:
        test eax, eax
        jz L26
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L26:
        mov eax, dword [ebp-4]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-4], eax
        jmp L24
L25:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_free:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-8], eax
L29:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L31
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L31:
        test eax, eax
        jz L30
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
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
        jz L32
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L32:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-8], eax
        jmp L29
L30:
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_largest:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-8], eax
L34:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L36
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L36:
        test eax, eax
        jz L35
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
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
        jz L39
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L40
        mov eax, dword [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_tm_holds
        add esp, 4
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
L40:
L39:
        test eax, eax
        jz L37
        mov eax, dword [ebp-8]
        mov dword [ebp-4], eax
L37:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-8], eax
        jmp L34
L35:
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_may:
        push ebp
        mov ebp, esp
        sub esp, 4
        call f_tm_free
        mov dword [ebp-4], eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L41
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L41:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0x1000
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L43
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L43:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        push eax
        mov eax, 3
        pop ebx
        imul eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_give:
        push ebp
        mov ebp, esp
        sub esp, 32
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, dword [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, dword [ebp+24]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, dword [ebp+20]
        push eax
        mov eax, dword [ebp+24]
        push eax
        call f_tm_may
        add esp, 4
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
L47:
        test eax, eax
        jz L45
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L45:
        call f_tm_head
        push eax
        mov eax, dword [ebp+20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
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
        mov dword [ebp-4], eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-8], eax
L48:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L49
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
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
        jz L52
        mov eax, dword [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L52
        mov eax, dword [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L53
        mov eax, dword [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L53:
L52:
        test eax, eax
        jz L50
        jmp L49
L50:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-8], eax
        jmp L48
L49:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L54
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L54:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_head
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L56
        mov eax, dword [ebp-12]
        mov dword [ebp-4], eax
L56:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        mov dword [ebp-16], eax
        mov eax, dword [ebp-4]
        push eax
        call f_tm_head
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-20], eax
        mov eax, 0
        mov dword [ebp-24], eax
        mov eax, 0
        mov dword [ebp-28], eax
        mov eax, dword [ebp-20]
        mov dword [ebp-32], eax
L58:
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L60
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 229
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L61
        mov eax, 1
        mov dword [ebp-24], eax
L61:
L59:
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-28], eax
        jmp L58
L60:
        mov eax, dword [ebp-24]
        test eax, eax
        jz L63
        mov ebx, g_TM_FAULTS
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, g_TM_FAULTS
        mov dword [ebx], eax
        mov eax, s_1
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
L63:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L65
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_tm_write
        add esp, 20
L65:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp+24]
        push eax
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+12]
        push eax
        call f_tm_write
        add esp, 20
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_tm_head
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 0
        push eax
        call f_tm_fill
        add esp, 12
        mov eax, dword [ebp-16]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_take:
        push ebp
        mov ebp, esp
        sub esp, 20
        mov eax, dword [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L69
        mov eax, dword [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L69
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L69:
        test eax, eax
        jz L67
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L67:
        mov eax, dword [ebp-4]
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-12], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        mov eax, dword [ebp-16]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L72
        mov eax, dword [ebp-16]
        push eax
        mov eax, 8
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
        jz L72
        mov eax, dword [ebp-16]
        push eax
        call f_tm_sound
        add esp, 4
L72:
        test eax, eax
        jz L70
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
L70:
        mov eax, dword [ebp-4]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L75
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0x5D4E
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L75:
        test eax, eax
        jz L73
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, dword [eax]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L78
        mov eax, dword [ebp-20]
        push eax
        call f_tm_sound
        add esp, 4
        test eax, eax
        jz L78
        mov eax, dword [ebp-20]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L78:
        test eax, eax
        jz L76
        mov eax, dword [ebp-20]
        mov dword [ebp-8], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
L76:
L73:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 229
        push eax
        call f_tm_fill
        add esp, 12
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_tm_write
        add esp, 20
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_hand:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+12]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L81
        mov eax, dword [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp+12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L81
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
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
        jnz L81
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L81:
        test eax, eax
        jz L79
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L79:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov dword [ebx], eax
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_lock:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L84
        mov eax, dword [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L84
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L84:
        test eax, eax
        jz L82
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L82:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, 3
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov dword [ebx], eax
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_whose:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L85
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L85:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_off:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov dword [ebp-4], eax
        mov eax, 1
        mov dword [ebp-8], eax
L87:
        mov eax, dword [ebp-8]
        test eax, eax
        jz L89
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L89:
        test eax, eax
        jz L88
        mov eax, 0
        mov dword [ebp-8], eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L90:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L91
        mov eax, dword [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+12]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L94
        mov eax, dword [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L95
        mov eax, dword [ebp-12]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L95:
L94:
        test eax, eax
        jz L92
        mov eax, dword [ebp-12]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        call f_tm_take
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, 1
        mov dword [ebp-8], eax
        jmp L91
L92:
        mov eax, dword [ebp-12]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-12], eax
        jmp L90
L91:
        jmp L87
L88:
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_leave:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L96
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L96:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 0
        push eax
        call f_tm_off
        add esp, 8
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_end_call:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L98
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L98:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        push eax
        call f_tm_off
        add esp, 8
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_list:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L100
        mov eax, s_2
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L100:
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-4], eax
L102:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L103
        mov eax, s_3
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, s_4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, s_5
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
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
        jz L104
        mov eax, s_6
        push eax
        call f_tm_puts
        add esp, 4
        jmp L105
L104:
        mov eax, s_7
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L106
        mov eax, s_8
        jmp L107
L106:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L108
        mov eax, s_9
        jmp L109
L108:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L110
        mov eax, s_10
        jmp L111
L110:
        mov eax, s_11
L111:
L109:
L107:
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L112
        mov eax, s_12
        jmp L113
L112:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L114
        mov eax, s_13
        jmp L115
L114:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L116
        mov eax, s_14
        jmp L117
L116:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L118
        mov eax, s_15
        jmp L119
L118:
        mov eax, s_16
L119:
L117:
L115:
L113:
        push eax
        call f_tm_puts
        add esp, 4
L105:
        call f_tm_nl
        mov eax, dword [ebp-4]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-4], eax
        jmp L102
L103:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_check:
        push ebp
        mov ebp, esp
        sub esp, 32
        mov eax, 0
        mov dword [ebp-4], eax
        mov eax, 0
        mov dword [ebp-8], eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L120:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L122
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L122:
        test eax, eax
        jz L121
        mov eax, dword [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-16], eax
        mov eax, dword [ebp-12]
        push eax
        call f_tm_sound
        add esp, 4
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L123
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, s_17
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, dword [ebp-12]
        mov eax, dword [eax]
        push eax
        mov eax, 0x5B4E
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L127
        mov eax, dword [ebp-12]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-12]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L127:
        test eax, eax
        jz L125
        mov eax, s_18
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L125:
        mov eax, s_19
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, s_20
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        jmp L124
L123:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 8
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
        jz L128
        mov eax, dword [ebp-12]
        push eax
        call f_tm_inside
        add esp, 4
        mov dword [ebp-20], eax
        mov eax, dword [ebp-12]
        push eax
        call f_tm_holds
        add esp, 4
        mov dword [ebp-24], eax
        mov eax, 0
        mov dword [ebp-28], eax
        mov eax, dword [ebp-24]
        mov dword [ebp-32], eax
L130:
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L132
        mov eax, dword [ebp-20]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 229
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L133
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, s_21
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-20]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        add eax, ebx
        push eax
        mov ebx, g_TM_FROM
        mov eax, dword [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, s_22
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        jmp L132
L133:
L131:
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-28], eax
        jmp L130
L132:
L128:
L124:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        mov eax, dword [ebp-12]
        push eax
        call f_tm_next
        add esp, 4
        mov dword [ebp-12], eax
        jmp L120
L121:
        mov eax, dword [ebp-8]
        push eax
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L135
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, s_23
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
L135:
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_at:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+12]
        push eax
        mov eax, 3
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_new:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+12]
        push eax
        mov eax, 3
        push eax
        mov eax, dword [ebp+8]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L137
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L137:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0x7B56
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_set:
        push ebp
        mov ebp, esp
        sub esp, 4
        mov eax, dword [ebp+24]
        push eax
        mov eax, dword [ebp+20]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp+16]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+12]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp+20]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_put:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+12]
        push eax
        call f_vt_at
        add esp, 8
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        mov dword [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_get:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp+8]
        push eax
        call f_vt_at
        add esp, 8
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_row:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+12]
        push eax
        call f_vt_get
        add esp, 8
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L141
        mov eax, dword [ebp-4]
        push eax
        call f_tm_whose
        add esp, 4
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L141:
        test eax, eax
        jz L139
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L139:
        mov eax, dword [ebp-4]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L144
        mov eax, dword [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L144:
        test eax, eax
        jz L142
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L142:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        push eax
        mov eax, 4
        pop ebx
        xchg eax, ebx
        cdq
        idiv ebx
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_check:
        push ebp
        mov ebp, esp
        sub esp, 40
        mov eax, dword [ebp+8]
        push eax
        call f_tm_whose
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L147
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L147
        mov eax, dword [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, dword [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L147
        mov eax, dword [ebp+8]
        mov eax, dword [eax]
        push eax
        mov eax, 0x7B56
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L147:
        test eax, eax
        jz L145
        mov eax, -1
        mov esp, ebp
        pop ebp
        ret
L145:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L150
        mov eax, 3
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        push eax
        mov eax, dword [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
L150:
        test eax, eax
        jz L148
        mov eax, -1
        mov esp, ebp
        pop ebp
        ret
L148:
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, dword [ebp-12]
        mov dword [ebp-40], eax
L151:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L153
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        mov eax, dword [eax]
        mov dword [ebp-24], eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-28], eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-32], eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L156
        mov eax, dword [ebp-24]
        push eax
        mov eax, 15
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L156:
        test eax, eax
        jz L154
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L154:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L157
        mov eax, dword [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, dword [ebp-32]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L161:
        test eax, eax
        jz L159
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L159:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L164
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jnz L165
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L165:
L164:
        test eax, eax
        jz L162
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L162:
L157:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L166
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        mov dword [ebp-36], eax
        mov eax, dword [ebp-36]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L170
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L170:
        test eax, eax
        jz L168
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L168:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L173
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L173:
        test eax, eax
        jz L171
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L171:
L166:
L152:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L151
L153:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_work:
        push ebp
        mov ebp, esp
        sub esp, 40
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+12]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        mov eax, dword [eax]
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L174
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L174:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L176
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L176:
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_vt_get
        add esp, 8
        mov dword [ebp-12], eax
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_vt_get
        add esp, 8
        mov dword [ebp-16], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L178
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-24], eax
        mov eax, 0
        mov dword [ebp-28], eax
        mov eax, dword [ebp+16]
        push eax
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp+8]
        push eax
        call f_vt_row
        add esp, 12
        mov dword [ebp-40], eax
L180:
        mov eax, dword [ebp-28]
        push eax
        mov eax, dword [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L182
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-32], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L183
        mov eax, dword [ebp-32]
        push eax
        mov eax, -1
        pop ebx
        xor eax, ebx
        mov dword [ebp-32], eax
        jmp L184
L183:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-36], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L185
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        and eax, ebx
        mov dword [ebp-32], eax
        jmp L186
L185:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 12
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L187
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        or eax, ebx
        mov dword [ebp-32], eax
        jmp L188
L187:
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        xor eax, ebx
        mov dword [ebp-32], eax
L188:
L186:
L184:
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        mov dword [ebx], eax
L181:
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-28], eax
        jmp L180
L182:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L178:
        mov eax, 0
        mov dword [ebp-20], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L189
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        and eax, ebx
        mov dword [ebp-20], eax
        jmp L190
L189:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L191
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        or eax, ebx
        mov dword [ebp-20], eax
        jmp L192
L191:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L193
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        xor eax, ebx
        mov dword [ebp-20], eax
        jmp L194
L193:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L195
        mov eax, dword [ebp-12]
        push eax
        mov eax, -1
        pop ebx
        xor eax, ebx
        mov dword [ebp-20], eax
        jmp L196
L195:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 6
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L197
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        add eax, ebx
        mov dword [ebp-20], eax
        jmp L198
L197:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 7
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L199
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-20], eax
        jmp L200
L199:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L201
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L203
        mov eax, 1
        mov dword [ebp-20], eax
L203:
        jmp L202
L201:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-20], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L205
        mov eax, dword [ebp-16]
        mov dword [ebp-20], eax
L205:
L202:
L200:
L198:
L196:
L194:
L192:
L190:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        mov dword [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_run:
        push ebp
        mov ebp, esp
        sub esp, 36
        mov eax, dword [ebp+12]
        push eax
        call f_vt_check
        add esp, 4
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L207
        mov ebx, g_VT_REFUSED
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, g_VT_REFUSED
        mov dword [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L207:
        mov eax, dword [ebp+12]
        push eax
        call f_tm_whose
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp+12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-8], eax
        mov eax, 0
        mov dword [ebp-12], eax
        mov eax, dword [ebp+8]
        mov dword [ebp-24], eax
L209:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L211
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, dword [ebp-8]
        mov dword [ebp-28], eax
L212:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L214
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-4]
        push eax
        call f_vt_work
        add esp, 12
L213:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L212
L214:
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, dword [ebp-8]
        mov dword [ebp-32], eax
L215:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L217
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        mov eax, dword [eax]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L218
        mov eax, dword [ebp-20]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_vt_get
        add esp, 8
        pop ebx
        mov dword [ebx], eax
L218:
L216:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L215
L217:
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, dword [ebp-8]
        mov dword [ebp-36], eax
L220:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L222
        mov eax, dword [ebp+12]
        push eax
        mov eax, dword [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        mov eax, dword [eax]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L223
        mov eax, dword [ebp-20]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        mov dword [ebx], eax
L223:
L221:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L220
L222:
        mov eax, dword [ebp+12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp+12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        pop ebx
        mov dword [ebx], eax
L210:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L209
L211:
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_name:
        push ebp
        mov ebp, esp
        mov eax, dword [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L225
        mov eax, s_24
        mov esp, ebp
        pop ebp
        ret
L225:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L227
        mov eax, s_25
        mov esp, ebp
        pop ebp
        ret
L227:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L229
        mov eax, s_26
        mov esp, ebp
        pop ebp
        ret
L229:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L231
        mov eax, s_27
        mov esp, ebp
        pop ebp
        ret
L231:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L233
        mov eax, s_28
        mov esp, ebp
        pop ebp
        ret
L233:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L235
        mov eax, s_29
        mov esp, ebp
        pop ebp
        ret
L235:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 6
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L237
        mov eax, s_30
        mov esp, ebp
        pop ebp
        ret
L237:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 7
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L239
        mov eax, s_31
        mov esp, ebp
        pop ebp
        ret
L239:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L241
        mov eax, s_32
        mov esp, ebp
        pop ebp
        ret
L241:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 9
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L243
        mov eax, s_33
        mov esp, ebp
        pop ebp
        ret
L243:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L245
        mov eax, s_34
        mov esp, ebp
        pop ebp
        ret
L245:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L247
        mov eax, s_35
        mov esp, ebp
        pop ebp
        ret
L247:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 12
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L249
        mov eax, s_36
        mov esp, ebp
        pop ebp
        ret
L249:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L251
        mov eax, s_37
        mov esp, ebp
        pop ebp
        ret
L251:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L253
        mov eax, s_38
        mov esp, ebp
        pop ebp
        ret
L253:
        mov eax, s_39
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_vt_list:
        push ebp
        mov ebp, esp
        sub esp, 20
        mov eax, dword [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-4], eax
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-20], eax
L255:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L257
        mov eax, dword [ebp+8]
        push eax
        mov eax, dword [ebp-8]
        push eax
        call f_vt_at
        add esp, 8
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        mov eax, dword [eax]
        mov dword [ebp-16], eax
        mov eax, s_40
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, s_4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        call f_vt_name
        add esp, 4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L258
        mov eax, s_41
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, dword [ebp-16]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L262
        mov eax, dword [ebp-16]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L262
        mov eax, dword [ebp-16]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L262:
        test eax, eax
        jz L260
        mov eax, s_42
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
L260:
L258:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L263
        mov eax, s_43
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_putn
        add esp, 4
L263:
        call f_tm_nl
L256:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L255
L257:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_puts:
        push ebp
        mov ebp, esp
L265:
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L266
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        call rt_putc
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp+8], eax
        jmp L265
L266:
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
        jz L267
        mov eax, 45
        call rt_putc
        mov eax, dword [ebp+8]
        neg eax
        mov dword [ebp+8], eax
L267:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L269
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
L269:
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
L271:
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L273
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L273:
        test eax, eax
        jz L272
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
        jmp L271
L272:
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
L274:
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
        jz L275
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L274
L275:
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
L276:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L278
        mov eax, 32
        call rt_putc
L277:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L276
L278:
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
        jz L279
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L279:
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
L281:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L283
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
        jz L284
        mov eax, dword [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L284:
L282:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L281
L283:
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
        jz L286
        mov eax, dword [ebp+12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_44
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L286:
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
        mov eax, s_45
        push eax
        call f_puts
        add esp, 4
        mov eax, s_0
        push eax
        call f_puts
        add esp, 4
        mov eax, s_22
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
        mov eax, s_46
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov dword [ebp-4], eax
        mov eax, 100
        mov dword [ebp-16], eax
L288:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L290
        mov eax, 2
        mov dword [ebp-8], eax
        mov eax, 1
        mov dword [ebp-12], eax
L291:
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
        jz L292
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
        jz L293
        mov eax, 0
        mov dword [ebp-12], eax
        jmp L292
L293:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L291
L292:
        mov eax, dword [ebp-12]
        test eax, eax
        jz L295
        mov eax, 32
        call rt_putc
        mov eax, dword [ebp-4]
        push eax
        call f_putn
        add esp, 4
L295:
L289:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L288
L290:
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
        mov eax, s_47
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
L297:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L299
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
L298:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L297
L299:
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
L300:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L302
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L301:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L300
L302:
        mov eax, s_48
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
        jz L303
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L303:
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
        mov eax, s_49
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_MOVES
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_50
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
        jz L305
        mov eax, s_51
        mov dword [ebp+8], eax
L305:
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
        jz L307
        mov eax, 31
        mov dword [ebp-4], eax
L307:
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-20], eax
L309:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L311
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
L310:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L309
L311:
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
L312:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L314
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
L315:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L317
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
        jz L318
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
L318:
L316:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L315
L317:
L313:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L312
L314:
        mov eax, s_52
        push eax
        call f_puts
        add esp, 4
        mov eax, b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, s_53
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
        mov eax, s_54
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, s_55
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
        mov eax, s_56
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
        mov eax, s_57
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
        mov eax, s_58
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
        mov eax, s_59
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
        mov eax, s_60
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
        mov eax, s_61
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        not eax
        push eax
        call f_putn
        add esp, 4
        mov eax, s_22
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
f_room:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L320
        mov eax, s_62
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L320:
        call f_tm_largest
        mov dword [ebp-4], eax
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L322
        mov eax, dword [ebp-4]
        push eax
        call f_tm_holds
        add esp, 4
        mov dword [ebp-8], eax
        mov ebx, g_OWNER
        mov eax, dword [ebx]
        push eax
        call f_tm_may
        add esp, 4
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L324
        mov ebx, g_OWNER
        mov eax, dword [ebx]
        push eax
        call f_tm_may
        add esp, 4
        mov dword [ebp-8], eax
L324:
L322:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 64
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L326
        mov eax, s_63
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L326:
        mov eax, s_64
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, s_65
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_66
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
        mov dword [ebp-4], eax
        mov eax, 0
        mov dword [ebp-8], eax
L328:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L329
        call rt_getc
        mov dword [ebp-12], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L330
        jmp L328
L330:
        mov eax, -1
        mov dword [ebp-16], eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L334
        mov eax, dword [ebp-12]
        push eax
        mov eax, 57
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L334:
        test eax, eax
        jz L332
        mov eax, dword [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L333
L332:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 97
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L337
        mov eax, dword [ebp-12]
        push eax
        mov eax, 102
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L337:
        test eax, eax
        jz L335
        mov eax, dword [ebp-12]
        push eax
        mov eax, 87
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L336
L335:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L340
        mov eax, dword [ebp-12]
        push eax
        mov eax, 70
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L340:
        test eax, eax
        jz L338
        mov eax, dword [ebp-12]
        push eax
        mov eax, 55
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L339
L338:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 46
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L341
        mov eax, -1
        mov esp, ebp
        pop ebp
        ret
L341:
L339:
L336:
L333:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L343
        mov eax, dword [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        imul eax, ebx
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
L343:
        jmp L328
L329:
        mov eax, dword [ebp-4]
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
        sub esp, 36
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L345
        call f_room
        mov esp, ebp
        pop ebp
        ret
L345:
        mov eax, 40
        mov dword [ebp-4], eax
        mov eax, s_67
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov dword [ebp-8], eax
L347:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L348
        call f_hexin
        mov dword [ebp-28], eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L349
        mov eax, s_68
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L349:
        mov eax, b_HEADBUF
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        mov byte [ebx], al
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L347
L348:
        mov eax, b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-12], eax
        mov eax, b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        mov dword [ebp-16], eax
        mov eax, b_HEADBUF
        movzx eax, byte [eax]
        push eax
        mov eax, 79
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L351
        mov eax, b_HEADBUF
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 77
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L351
        mov eax, b_HEADBUF
        push eax
        mov eax, 2
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 83
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L351
        mov eax, b_HEADBUF
        push eax
        mov eax, 3
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L351:
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        test eax, eax
        jz L352
        mov eax, b_HEADBUF
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L352
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L352
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L352
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L352:
        mov dword [ebp-20], eax
        mov eax, 0
        mov dword [ebp-24], eax
        mov eax, dword [ebp-20]
        test eax, eax
        jz L353
        mov ebx, g_OWNER
        mov eax, dword [ebx]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        push eax
        mov eax, 4
        push eax
        mov eax, b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-24], eax
L353:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L355
        mov eax, 0
        mov dword [ebp-32], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-36], eax
L357:
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L359
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        add eax, ebx
        push eax
        mov eax, b_HEADBUF
        push eax
        mov eax, dword [ebp-32]
        pop ebx
        add eax, ebx
        movzx eax, byte [eax]
        pop ebx
        mov byte [ebx], al
L358:
        mov eax, dword [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-32], eax
        jmp L357
L359:
L355:
L360:
        call f_hexin
        mov dword [ebp-28], eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L362
        jmp L361
L362:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L366
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L366:
        test eax, eax
        jz L364
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        mov byte [ebx], al
L364:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L360
L361:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L369
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L369:
        test eax, eax
        jz L367
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L370
        mov eax, dword [ebp-24]
        push eax
        call f_tm_take
        add esp, 4
L370:
        mov eax, s_69
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L367:
        mov eax, dword [ebp-24]
        push eax
        call f_tm_lock
        add esp, 4
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 24
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 28
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_put
        add esp, 20
        mov ebx, g_OWNER
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, g_OWNER
        mov dword [ebx], eax
        mov eax, s_70
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_71
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_72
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
f_drop:
        push ebp
        mov ebp, esp
        sub esp, 20
        mov eax, dword [ebp+8]
        push eax
        call f_find
        add esp, 4
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L372
        mov eax, s_73
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L372:
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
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
        jz L374
        mov eax, dword [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_tm_whose
        add esp, 4
        mov dword [ebp-8], eax
L374:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L376
        mov eax, s_74
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L376:
        mov eax, dword [ebp-8]
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, b_CAB
        push eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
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
        mov dword [ebp-12], eax
L378:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L379
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, 5
        mov dword [ebp-20], eax
L380:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L382
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 5
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        mov dword [ebx], eax
L381:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L380
L382:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L378
L379:
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov ebx, g_COUNT
        mov dword [ebx], eax
        mov eax, s_75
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
f_trial:
        push ebp
        mov ebp, esp
        sub esp, 24
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L383
        mov eax, s_76
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L383:
        mov eax, 7
        push eax
        mov eax, 100
        push eax
        mov eax, 2
        push eax
        mov eax, 1
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-4], eax
        mov eax, 7
        push eax
        mov eax, 0x3E8
        push eax
        mov eax, 2
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-8], eax
        mov eax, 8
        push eax
        mov eax, 64
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-12], eax
        mov eax, s_77
        push eax
        call f_say
        add esp, 4
        call f_tm_list
        mov eax, s_78
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        mov eax, 10
        pop ebx
        add eax, ebx
        push eax
        call f_tm_whose
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, s_79
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        mov eax, 9
        push eax
        call f_tm_hand
        add esp, 8
        mov eax, dword [ebp-12]
        push eax
        call f_tm_whose
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, s_80
        push eax
        call f_say
        add esp, 4
        mov eax, s_81
        push eax
        call f_puts
        add esp, 4
        mov eax, 7
        push eax
        call f_tm_free
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L385
        mov eax, s_82
        push eax
        call f_say
        add esp, 4
        jmp L386
L385:
        mov eax, s_83
        push eax
        call f_say
        add esp, 4
L386:
        mov eax, s_84
        push eax
        call f_puts
        add esp, 4
        mov eax, 7
        push eax
        call f_tm_end_call
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, s_85
        push eax
        call f_say
        add esp, 4
        mov eax, s_86
        push eax
        call f_say
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        call f_tm_find
        add esp, 4
        mov dword [ebp-16], eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-20], eax
        call f_tm_largest
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, 40
        pop ebx
        add eax, ebx
        mov dword [ebp-24], eax
        mov eax, dword [ebp-20]
        push eax
        mov eax, 0
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        mov byte [ebx], al
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_87
        push eax
        call f_say
        add esp, 4
        mov eax, dword [ebp-20]
        push eax
        mov eax, 0x5D4E
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 229
        pop ebx
        mov byte [ebx], al
        mov eax, 7
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, 9
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, s_88
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_89
        push eax
        call f_say
        add esp, 4
        call f_tm_list
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_circuits:
        push ebp
        mov ebp, esp
        sub esp, 44
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L387
        mov eax, s_90
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L387:
        mov eax, s_91
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        mov eax, 8
        push eax
        call f_vt_new
        add esp, 8
        mov dword [ebp-4], eax
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        mov eax, 1
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 2
        push eax
        mov eax, 1
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 3
        push eax
        mov eax, 4
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        push eax
        mov eax, 4
        push eax
        mov eax, 3
        push eax
        mov eax, 2
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 5
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 6
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 2
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 7
        push eax
        mov eax, 3
        push eax
        mov eax, 5
        push eax
        mov eax, 6
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 2
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, dword [ebp-4]
        push eax
        call f_vt_list
        add esp, 4
        mov eax, s_92
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, s_93
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 7
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, s_22
        push eax
        call f_say
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        push eax
        mov eax, 12
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        mov eax, 10
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, s_94
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 4
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, s_95
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 7
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, s_22
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        mov eax, 3
        push eax
        call f_vt_new
        add esp, 8
        mov dword [ebp-8], eax
        mov eax, dword [ebp-8]
        push eax
        mov eax, 0
        push eax
        mov eax, 3
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        push eax
        mov eax, 10
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        push eax
        mov eax, 6
        push eax
        mov eax, 1
        push eax
        mov eax, 0
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-8]
        push eax
        mov eax, 10
        push eax
        call f_vt_run
        add esp, 8
        mov eax, s_96
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, s_22
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        mov eax, 32
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-12], eax
        mov eax, 7
        push eax
        mov eax, 32
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-16], eax
        mov eax, 7
        push eax
        mov eax, 32
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-20], eax
        mov eax, 0
        mov dword [ebp-24], eax
        mov eax, 8
        mov dword [ebp-40], eax
L389:
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L391
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        pop ebx
        mov dword [ebx], eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, 255
        push eax
        mov eax, dword [ebp-24]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        mov dword [ebx], eax
L390:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-24], eax
        jmp L389
L391:
        mov eax, 7
        push eax
        mov eax, 3
        push eax
        call f_vt_new
        add esp, 8
        mov dword [ebp-28], eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 0
        push eax
        mov eax, dword [ebp-12]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        push eax
        mov eax, dword [ebp-16]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-28]
        push eax
        mov eax, 2
        push eax
        mov eax, 13
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        call f_vt_set
        add esp, 20
        mov eax, dword [ebp-28]
        push eax
        mov eax, 2
        push eax
        mov eax, dword [ebp-20]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, 0
        mov dword [ebp-32], eax
        mov eax, 0
        mov dword [ebp-24], eax
        mov eax, 8
        mov dword [ebp-44], eax
L392:
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-44]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L394
        mov eax, dword [ebp-20]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        pop ebx
        xor eax, ebx
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L395
        mov eax, dword [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-32], eax
L395:
L393:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-24], eax
        jmp L392
L394:
        mov eax, s_97
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-32]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_98
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-20]
        mov eax, dword [eax]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_99
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-20]
        push eax
        mov eax, 28
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_22
        push eax
        call f_say
        add esp, 4
        mov eax, s_100
        push eax
        call f_say
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 3
        push eax
        mov eax, 4
        push eax
        mov eax, 0
        push eax
        mov eax, 9
        push eax
        call f_vt_set
        add esp, 20
        mov eax, s_101
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L397
        mov eax, s_102
        jmp L398
L397:
        mov eax, s_103
L398:
        push eax
        call f_say
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 3
        push eax
        mov eax, 4
        push eax
        mov eax, 0
        push eax
        mov eax, 6
        push eax
        call f_vt_set
        add esp, 20
        mov eax, s_104
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L399
        mov eax, s_102
        jmp L400
L399:
        mov eax, s_103
L400:
        push eax
        call f_say
        add esp, 4
        mov eax, 8
        push eax
        mov eax, 32
        push eax
        mov eax, 2
        push eax
        mov eax, 3
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov dword [ebp-36], eax
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        push eax
        mov eax, dword [ebp-36]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, s_105
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-28]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L401
        mov eax, s_102
        jmp L402
L401:
        mov eax, s_103
L402:
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, 8
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, s_106
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_107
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
L403:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L405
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
        mov eax, s_40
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
L404:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L403
L405:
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
        mov eax, s_108
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L406:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L408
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
        jz L411
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, s_109
        push eax
        call f_same
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L411:
        test eax, eax
        jz L409
        mov eax, s_40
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
        mov eax, s_110
        push eax
        call f_run
        add esp, 8
L409:
L407:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L406
L408:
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
L412:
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
        jz L414
        jmp L412
L414:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L416
        jmp L413
L416:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L420
        mov eax, dword [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L420:
        test eax, eax
        jz L418
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L421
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
L421:
        jmp L412
L418:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L425
        mov eax, dword [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L425:
        test eax, eax
        jz L423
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
L423:
        jmp L412
L413:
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
L426:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L428
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L428:
        test eax, eax
        jz L427
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L426
L427:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L429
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
L431:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L432
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L431
L432:
L429:
        mov eax, b_LINE
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L433
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L433:
        mov eax, b_LINE
        push eax
        mov eax, s_111
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L435
        mov eax, s_112
        push eax
        call f_say
        add esp, 4
        mov eax, s_113
        push eax
        call f_say
        add esp, 4
        mov eax, s_114
        push eax
        call f_say
        add esp, 4
        mov eax, s_115
        push eax
        call f_say
        add esp, 4
        mov eax, s_116
        push eax
        call f_say
        add esp, 4
        mov eax, s_117
        push eax
        call f_say
        add esp, 4
        mov eax, s_118
        push eax
        call f_say
        add esp, 4
        mov eax, s_119
        push eax
        call f_say
        add esp, 4
        mov eax, s_120
        push eax
        call f_say
        add esp, 4
        mov eax, s_121
        push eax
        call f_say
        add esp, 4
        mov eax, s_122
        push eax
        call f_say
        add esp, 4
        mov eax, s_123
        push eax
        call f_say
        add esp, 4
        mov eax, s_124
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L435:
        mov eax, b_LINE
        push eax
        mov eax, s_125
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L437
        call f_listing
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L437:
        mov eax, b_LINE
        push eax
        mov eax, s_126
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L439
        call f_selftest
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L439:
        mov eax, b_LINE
        push eax
        mov eax, s_127
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L441
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L441:
        mov eax, b_LINE
        push eax
        mov eax, s_128
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L443
        call f_room
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L443:
        mov eax, b_LINE
        push eax
        mov eax, s_129
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L445
        call f_load
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L445:
        mov eax, b_LINE
        push eax
        mov eax, s_130
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L447
        mov eax, dword [ebp-4]
        push eax
        call f_drop
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L447:
        mov eax, b_LINE
        push eax
        mov eax, s_131
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L449
        call f_tm_list
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L449:
        mov eax, b_LINE
        push eax
        mov eax, s_132
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L451
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_107
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L451:
        mov eax, b_LINE
        push eax
        mov eax, s_133
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L453
        call f_trial
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L453:
        mov eax, b_LINE
        push eax
        mov eax, s_134
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L455
        call f_circuits
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L455:
        mov eax, b_LINE
        push eax
        mov eax, s_135
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L459
        mov eax, b_LINE
        push eax
        mov eax, s_136
        push eax
        call f_same
        add esp, 8
L459:
        test eax, eax
        jz L457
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
        jz L460
        mov eax, s_73
        push eax
        call f_say
        add esp, 4
        jmp L461
L460:
        mov eax, b_LINE
        push eax
        mov eax, s_136
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L462
        mov eax, s_137
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_138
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
        mov eax, s_139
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
        jmp L463
L462:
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
        jz L464
        mov eax, s_140
        push eax
        call f_say
        add esp, 4
        jmp L465
L464:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_say
        add esp, 4
L465:
L463:
L461:
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L457:
        mov eax, b_LINE
        mov dword [ebp-8], eax
        mov eax, b_LINE
        push eax
        mov eax, s_141
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L466
        mov eax, dword [ebp-4]
        mov dword [ebp-8], eax
L468:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L470
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L470:
        test eax, eax
        jz L469
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L468
L469:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L471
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
L471:
L466:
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
        jz L473
        mov eax, s_142
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L473:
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
        mov eax, s_143
        push eax
        mov eax, s_144
        push eax
        mov eax, s_145
        push eax
        mov eax, s_146
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_147
        push eax
        mov eax, s_144
        push eax
        mov eax, s_148
        push eax
        mov eax, s_149
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_150
        push eax
        mov eax, s_151
        push eax
        mov eax, s_152
        push eax
        mov eax, 0
        push eax
        mov eax, f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, s_153
        push eax
        mov eax, s_151
        push eax
        mov eax, s_154
        push eax
        mov eax, 0
        push eax
        mov eax, f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, s_155
        push eax
        mov eax, s_151
        push eax
        mov eax, s_156
        push eax
        mov eax, 0
        push eax
        mov eax, f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, s_157
        push eax
        mov eax, s_151
        push eax
        mov eax, s_158
        push eax
        mov eax, 0
        push eax
        mov eax, f_total
        push eax
        call f_put
        add esp, 20
        mov eax, s_159
        push eax
        mov eax, s_151
        push eax
        mov eax, s_160
        push eax
        mov eax, 0
        push eax
        mov eax, f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, s_161
        push eax
        mov eax, s_151
        push eax
        mov eax, s_162
        push eax
        mov eax, 0
        push eax
        mov eax, f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, s_163
        push eax
        mov eax, s_151
        push eax
        mov eax, s_164
        push eax
        mov eax, 0
        push eax
        mov eax, f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, s_109
        push eax
        mov eax, s_151
        push eax
        mov eax, s_165
        push eax
        mov eax, 0
        push eax
        mov eax, f_echo
        push eax
        call f_put
        add esp, 20
        call f_nl
        mov eax, b_SLOTS
        push eax
        mov eax, 0x40000
        push eax
        call f_tm_start
        add esp, 8
        mov eax, s_166
        push eax
        call f_puts
        add esp, 4
        mov eax, s_0
        push eax
        call f_say
        add esp, 4
        mov eax, s_167
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_168
        push eax
        call f_say
        add esp, 4
        mov eax, s_169
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_170
        push eax
        call f_say
        add esp, 4
        call f_selftest
L475:
        mov eax, s_171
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
        jz L477
        jmp L476
L477:
        jmp L475
L476:
        mov eax, s_172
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
s_1: db 'Trainman: memory nobody had was written to; the bank is cleared and given.', 0
s_2: db '  Trainman has no memory to give on this machine.', 0
s_3: db '  at ', 0
s_4: db ': ', 0
s_5: db ' bytes, ', 0
s_6: db 'nobody', 39, 's', 0
s_7: db 'owner ', 0
s_8: db ', code', 0
s_9: db ', data', 0
s_10: db ', code locked', 0
s_11: db ', ?', 0
s_12: db ', to the end of the call', 0
s_13: db ', to the end of the program', 0
s_14: db ', until given back', 0
s_15: db ', for good', 0
s_16: db ', no ticket', 0
s_17: db '  the bank at ', 0
s_18: db ': its head was written over - the row cannot be walked past it.', 0
s_19: db ': its end was written over (owner ', 0
s_20: db ' ran past what he was given).', 0
s_21: db '  memory nobody has was written to, at ', 0
s_22: db '.', 0
s_23: db '  the banks do not add up to the memory taken.', 0
s_24: db 'constant', 0
s_25: db 'input', 0
s_26: db 'and', 0
s_27: db 'or', 0
s_28: db 'xor', 0
s_29: db 'not', 0
s_30: db 'add', 0
s_31: db 'sub', 0
s_32: db 'less', 0
s_33: db 'choose', 0
s_34: db 'latch', 0
s_35: db 'row and', 0
s_36: db 'row or', 0
s_37: db 'row xor', 0
s_38: db 'row not', 0
s_39: db '?', 0
s_40: db '  ', 0
s_41: db ' of ', 0
s_42: db ' and ', 0
s_43: db ' = ', 0
s_44: db ': an object with no socket (show it, or read its meta).', 0
s_45: db 'Hello from an object of NinuxOS on ', 0
s_46: db 'Primes below 100:', 0
s_47: db 'Fibonacci:', 0
s_48: db '1 + 2 + ... + 100 = ', 0
s_49: db 'Ten discs of Hanoi moved in ', 0
s_50: db ' moves.', 0
s_51: db 'functional objects', 0
s_52: db 'Its letters in order: [', 0
s_53: db ']', 0
s_54: db 'A word of this machine: ', 0
s_55: db ' bits. 7 * -6 = ', 0
s_56: db ', 1 << 12 = ', 0
s_57: db ', 30000 >> 3 = ', 0
s_58: db ', 30000 // 7 = ', 0
s_59: db ', 30000 % 7 = ', 0
s_60: db ', 12 ^ 7 = ', 0
s_61: db ', ~12 = ', 0
s_62: db 'This machine runs code only from where nothing can be written: no object can come later.', 0
s_63: db 'Trainman has no bank to give now.', 0
s_64: db 'An object that comes now is to lie at ', 0
s_65: db '; ', 0
s_66: db ' bytes are free.', 0
s_67: db 'Send the object: two hex letters a byte, a full stop after the last.', 0
s_68: db 'That was too short to be an object.', 0
s_69: db 'Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full.', 0
s_70: db 'Taken into the cabinet: ', 0
s_71: db ', ', 0
s_72: db ' bytes.', 0
s_73: db 'No such object in the cabinet.', 0
s_74: db 'That object is part of the seed itself: it does not leave.', 0
s_75: db 'Gone from the cabinet; its bank is nobody', 39, 's again.', 0
s_76: db 'Trainman has no memory to give on this machine.', 0
s_77: db 'Three banks given: two to owner 7, one to owner 8.', 0
s_78: db 'An address inside the second is owner ', 0
s_79: db 39, 's. The third is handed over: now owner ', 0
s_80: db 39, 's.', 0
s_81: db 'Owner 7 asks for all there is: ', 0
s_82: db 'refused - a passenger gets a share of what is left, not all.', 0
s_83: db 'GIVEN - that is wrong.', 0
s_84: db 'The call of owner 7 ends: ', 0
s_85: db ' bank comes back.', 0
s_86: db 'Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:', 0
s_87: db ' faults found.', 0
s_88: db 'Set right, and owners 7 and 9 leave: ', 0
s_89: db ' faults. The row now:', 0
s_90: db 'Vatman has no memory to drive in on this machine.', 0
s_91: db 'A full adder written as a circuit - three inputs, five gates:', 0
s_92: db '1 + 1 + 1: sum ', 0
s_93: db ', carry ', 0
s_94: db 'The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums ', 0
s_95: db ', carries ', 0
s_96: db 'A latch and an adder in a loop, driven ten ticks, count by 3: ', 0
s_97: db 'Two rows of memory XORed into a third where they lie, by one element: ', 0
s_98: db ' of 8 words right; the first is ', 0
s_99: db ', the last ', 0
s_100: db 'Three circuits that must not run:', 0
s_101: db '  a link that points past the row: ', 0
s_102: db 'refused.', 0
s_103: db 'DRIVEN - that is wrong.', 0
s_104: db '  a loop that goes through no latch: ', 0
s_105: db '  a row that is another owner', 39, 's bank: ', 0
s_106: db 'Owners 7 and 8 leave; the conductor finds ', 0
s_107: db ' faults in the row of banks.', 0
s_108: db 'Self-test: every program of the cabinet is called.', 0
s_109: db 'echo', 0
s_110: db 0
s_111: db 'help', 0
s_112: db 'list            the objects of the cabinet', 0
s_113: db 'show NAME       the DATA of an object, if it is a text', 0
s_114: db 'meta NAME       its META', 0
s_115: db 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_116: db 'selftest        every program called', 0
s_117: db 'room            where an object that comes later is to lie', 0
s_118: db 'load            an object taken from the serial line into the cabinet', 0
s_119: db 'drop NAME       an object that came later leaves; its bank is given back', 0
s_120: db 'banks           the whole memory, bank by bank: whose, what, until when', 0
s_121: db 'check           every bank looked at: heads, ends, and what nobody has', 0
s_122: db 'trainman        the conductor tried', 0
s_123: db 'vatman          the driver of circuits in memory tried', 0
s_124: db 'off             the machine stops', 0
s_125: db 'list', 0
s_126: db 'selftest', 0
s_127: db 'off', 0
s_128: db 'room', 0
s_129: db 'load', 0
s_130: db 'drop', 0
s_131: db 'banks', 0
s_132: db 'check', 0
s_133: db 'trainman', 0
s_134: db 'vatman', 0
s_135: db 'show', 0
s_136: db 'meta', 0
s_137: db 'name:', 0
s_138: db '  type:', 0
s_139: db '  what:', 0
s_140: db 'That object has no text as DATA (it is a program: type its name).', 0
s_141: db 'run', 0
s_142: db 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_143: db 'readme', 0
s_144: db 'text', 0
s_145: db 'what this is', 0
s_146: db 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_147: db 'rules', 0
s_148: db 'the rules of the system', 0
s_149: db 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_150: db 'hello', 0
s_151: db 'app', 0
s_152: db 'a greeting', 0
s_153: db 'primes', 0
s_154: db 'the primes below 100', 0
s_155: db 'fib', 0
s_156: db '23 numbers of Fibonacci', 0
s_157: db 'total', 0
s_158: db '1 + 2 + ... + 100', 0
s_159: db 'hanoi', 0
s_160: db 'ten discs moved, the moves counted', 0
s_161: db 'sort', 0
s_162: db 'the letters of a text put in order', 0
s_163: db 'bits', 0
s_164: db 'the word of this machine and its arithmetic', 0
s_165: db 'what was typed, said back', 0
s_166: db 'NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_167: db 'Cabinet: ', 0
s_168: db ' objects. Type ', 39, 'help', 39, '.', 0
s_169: db 'Trainman holds ', 0
s_170: db ' bytes of memory: every one of them lies in a bank.', 0
s_171: db 'ninux> ', 0
s_172: db 'The machine stops.', 0
load_end:

section .bss
b_CAB: resb 320
b_LINE: resb 80
b_WORK: resb 32
b_SLOTS: resb 262144
b_HEADBUF: resb 80
g_TM_FROM: resb 4
g_TM_BYTES: resb 4
g_TM_FAULTS: resb 4
g_VT_REFUSED: resb 4
g_COUNT: resb 4
g_MOVES: resb 4
g_OWNER: resb 4
boot_stack: resb 65536
boot_stack_top:
bss_end:
