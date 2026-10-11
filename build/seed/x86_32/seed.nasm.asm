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
f_puts:
        push ebp
        mov ebp, esp
L137:
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L138
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        call rt_putc
        mov eax, dword [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp+8], eax
        jmp L137
L138:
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
        jz L139
        mov eax, 45
        call rt_putc
        mov eax, dword [ebp+8]
        neg eax
        mov dword [ebp+8], eax
L139:
        mov eax, dword [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L141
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
L141:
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
L143:
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L145
        mov eax, dword [ebp+12]
        movzx eax, byte [eax]
        push eax
        mov eax, dword [ebp+8]
        movzx eax, byte [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L145:
        test eax, eax
        jz L144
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
        jmp L143
L144:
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
L146:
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
        jz L147
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L146
L147:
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
L148:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L150
        mov eax, 32
        call rt_putc
L149:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L148
L150:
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
        jz L151
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L151:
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
L153:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L155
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
        jz L156
        mov eax, dword [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L156:
L154:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L153
L155:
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
        jz L158
        mov eax, dword [ebp+12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_24
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L158:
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
        mov eax, s_25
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
        mov eax, s_26
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov dword [ebp-4], eax
        mov eax, 100
        mov dword [ebp-16], eax
L160:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L162
        mov eax, 2
        mov dword [ebp-8], eax
        mov eax, 1
        mov dword [ebp-12], eax
L163:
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
        jz L164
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
        jz L165
        mov eax, 0
        mov dword [ebp-12], eax
        jmp L164
L165:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L163
L164:
        mov eax, dword [ebp-12]
        test eax, eax
        jz L167
        mov eax, 32
        call rt_putc
        mov eax, dword [ebp-4]
        push eax
        call f_putn
        add esp, 4
L167:
L161:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L160
L162:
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
        mov eax, s_27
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
L169:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L171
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
L170:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L169
L171:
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
L172:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L174
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
L173:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L172
L174:
        mov eax, s_28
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
        jz L175
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L175:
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
        mov eax, s_29
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_MOVES
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_30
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
        jz L177
        mov eax, s_31
        mov dword [ebp+8], eax
L177:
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
        jz L179
        mov eax, 31
        mov dword [ebp-4], eax
L179:
        mov eax, 0
        mov dword [ebp-8], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-20], eax
L181:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L183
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
L182:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L181
L183:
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
L184:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L186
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
L187:
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L189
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
        jz L190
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
L190:
L188:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-12], eax
        jmp L187
L189:
L185:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L184
L186:
        mov eax, s_32
        push eax
        call f_puts
        add esp, 4
        mov eax, b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, s_33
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
        mov eax, s_34
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, s_35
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
        mov eax, s_36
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
        mov eax, s_37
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
        mov eax, s_38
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
        mov eax, s_39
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
        mov eax, s_40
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
        mov eax, s_41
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
        jz L192
        mov eax, s_42
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L192:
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
        jz L194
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
        jz L196
        mov ebx, g_OWNER
        mov eax, dword [ebx]
        push eax
        call f_tm_may
        add esp, 4
        mov dword [ebp-8], eax
L196:
L194:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 64
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L198
        mov eax, s_43
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L198:
        mov eax, s_44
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
        mov eax, s_45
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_46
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
L200:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L201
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
        jz L202
        jmp L200
L202:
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
        jz L206
        mov eax, dword [ebp-12]
        push eax
        mov eax, 57
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L206:
        test eax, eax
        jz L204
        mov eax, dword [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L205
L204:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 97
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L209
        mov eax, dword [ebp-12]
        push eax
        mov eax, 102
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L209:
        test eax, eax
        jz L207
        mov eax, dword [ebp-12]
        push eax
        mov eax, 87
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L208
L207:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L212
        mov eax, dword [ebp-12]
        push eax
        mov eax, 70
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L212:
        test eax, eax
        jz L210
        mov eax, dword [ebp-12]
        push eax
        mov eax, 55
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov dword [ebp-16], eax
        jmp L211
L210:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 46
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L213
        mov eax, -1
        mov esp, ebp
        pop ebp
        ret
L213:
L211:
L208:
L205:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L215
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
L215:
        jmp L200
L201:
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
        jz L217
        call f_room
        mov esp, ebp
        pop ebp
        ret
L217:
        mov eax, 40
        mov dword [ebp-4], eax
        mov eax, s_47
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov dword [ebp-8], eax
L219:
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L220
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
        jz L221
        mov eax, s_48
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L221:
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
        jmp L219
L220:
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
        jz L223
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
        jz L223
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
        jz L223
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
L223:
        mov dword [ebp-20], eax
        mov eax, dword [ebp-20]
        test eax, eax
        jz L224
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
        jz L224
        mov eax, dword [ebp-12]
        push eax
        mov eax, dword [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L224
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L224
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L224:
        mov dword [ebp-20], eax
        mov eax, 0
        mov dword [ebp-24], eax
        mov eax, dword [ebp-20]
        test eax, eax
        jz L225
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
L225:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L227
        mov eax, 0
        mov dword [ebp-32], eax
        mov eax, dword [ebp-4]
        mov dword [ebp-36], eax
L229:
        mov eax, dword [ebp-32]
        push eax
        mov eax, dword [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L231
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
L230:
        mov eax, dword [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-32], eax
        jmp L229
L231:
L227:
L232:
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
        jz L234
        jmp L233
L234:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L238
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L238:
        test eax, eax
        jz L236
        mov eax, dword [ebp-24]
        push eax
        mov eax, dword [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, dword [ebp-28]
        pop ebx
        mov byte [ebx], al
L236:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-8], eax
        jmp L232
L233:
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L241
        mov eax, dword [ebp-8]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L241:
        test eax, eax
        jz L239
        mov eax, dword [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L242
        mov eax, dword [ebp-24]
        push eax
        call f_tm_take
        add esp, 4
L242:
        mov eax, s_49
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L239:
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
        mov eax, s_50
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
        mov eax, s_51
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_52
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
        jz L244
        mov eax, s_53
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L244:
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
        jz L246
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
L246:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L248
        mov eax, s_54
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L248:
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
L250:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L251
        mov eax, 0
        mov dword [ebp-16], eax
        mov eax, 5
        mov dword [ebp-20], eax
L252:
        mov eax, dword [ebp-16]
        push eax
        mov eax, dword [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L254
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
L253:
        mov eax, dword [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-16], eax
        jmp L252
L254:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L250
L251:
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov ebx, g_COUNT
        mov dword [ebx], eax
        mov eax, s_55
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
        jz L255
        mov eax, s_56
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L255:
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
        mov eax, s_57
        push eax
        call f_say
        add esp, 4
        call f_tm_list
        mov eax, s_58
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
        mov eax, s_59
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
        mov eax, s_60
        push eax
        call f_say
        add esp, 4
        mov eax, s_61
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
        jz L257
        mov eax, s_62
        push eax
        call f_say
        add esp, 4
        jmp L258
L257:
        mov eax, s_63
        push eax
        call f_say
        add esp, 4
L258:
        mov eax, s_64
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
        mov eax, s_65
        push eax
        call f_say
        add esp, 4
        mov eax, s_66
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
        mov eax, s_67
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
        mov eax, s_68
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_69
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
f_listing:
        push ebp
        mov ebp, esp
        sub esp, 12
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L259:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L261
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
        mov eax, s_70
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
L260:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L259
L261:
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
        mov eax, s_71
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov dword [ebp-4], eax
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        mov dword [ebp-12], eax
L262:
        mov eax, dword [ebp-4]
        push eax
        mov eax, dword [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L264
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
        jz L267
        mov eax, dword [ebp-8]
        mov eax, dword [eax]
        push eax
        mov eax, s_72
        push eax
        call f_same
        add esp, 8
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L267:
        test eax, eax
        jz L265
        mov eax, s_70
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
        mov eax, s_73
        push eax
        call f_run
        add esp, 8
L265:
L263:
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L262
L264:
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
L268:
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
        jz L270
        jmp L268
L270:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L272
        jmp L269
L272:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L276
        mov eax, dword [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L276:
        test eax, eax
        jz L274
        mov eax, dword [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L277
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
L277:
        jmp L268
L274:
        mov eax, dword [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L281
        mov eax, dword [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L281:
        test eax, eax
        jz L279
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
L279:
        jmp L268
L269:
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
L282:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L284
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L284:
        test eax, eax
        jz L283
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L282
L283:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L285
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
L287:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L288
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L287
L288:
L285:
        mov eax, b_LINE
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L289
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L289:
        mov eax, b_LINE
        push eax
        mov eax, s_74
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L291
        mov eax, s_75
        push eax
        call f_say
        add esp, 4
        mov eax, s_76
        push eax
        call f_say
        add esp, 4
        mov eax, s_77
        push eax
        call f_say
        add esp, 4
        mov eax, s_78
        push eax
        call f_say
        add esp, 4
        mov eax, s_79
        push eax
        call f_say
        add esp, 4
        mov eax, s_80
        push eax
        call f_say
        add esp, 4
        mov eax, s_81
        push eax
        call f_say
        add esp, 4
        mov eax, s_82
        push eax
        call f_say
        add esp, 4
        mov eax, s_83
        push eax
        call f_say
        add esp, 4
        mov eax, s_84
        push eax
        call f_say
        add esp, 4
        mov eax, s_85
        push eax
        call f_say
        add esp, 4
        mov eax, s_86
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L291:
        mov eax, b_LINE
        push eax
        mov eax, s_87
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L293
        call f_listing
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L293:
        mov eax, b_LINE
        push eax
        mov eax, s_88
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L295
        call f_selftest
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L295:
        mov eax, b_LINE
        push eax
        mov eax, s_89
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L297
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L297:
        mov eax, b_LINE
        push eax
        mov eax, s_90
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L299
        call f_room
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L299:
        mov eax, b_LINE
        push eax
        mov eax, s_91
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L301
        call f_load
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L301:
        mov eax, b_LINE
        push eax
        mov eax, s_92
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L303
        mov eax, dword [ebp-4]
        push eax
        call f_drop
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L303:
        mov eax, b_LINE
        push eax
        mov eax, s_93
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L305
        call f_tm_list
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L305:
        mov eax, b_LINE
        push eax
        mov eax, s_94
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L307
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, s_95
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L307:
        mov eax, b_LINE
        push eax
        mov eax, s_96
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L309
        call f_trial
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L309:
        mov eax, b_LINE
        push eax
        mov eax, s_97
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L313
        mov eax, b_LINE
        push eax
        mov eax, s_98
        push eax
        call f_same
        add esp, 8
L313:
        test eax, eax
        jz L311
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
        jz L314
        mov eax, s_53
        push eax
        call f_say
        add esp, 4
        jmp L315
L314:
        mov eax, b_LINE
        push eax
        mov eax, s_98
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L316
        mov eax, s_99
        push eax
        call f_puts
        add esp, 4
        mov eax, dword [ebp-12]
        mov eax, dword [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, s_100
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
        mov eax, s_101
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
        jmp L317
L316:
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
        jz L318
        mov eax, s_102
        push eax
        call f_say
        add esp, 4
        jmp L319
L318:
        mov eax, dword [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, dword [eax]
        push eax
        call f_say
        add esp, 4
L319:
L317:
L315:
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L311:
        mov eax, b_LINE
        mov dword [ebp-8], eax
        mov eax, b_LINE
        push eax
        mov eax, s_103
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L320
        mov eax, dword [ebp-4]
        mov dword [ebp-8], eax
L322:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L324
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L324:
        test eax, eax
        jz L323
        mov eax, dword [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov dword [ebp-4], eax
        jmp L322
L323:
        mov eax, dword [ebp-4]
        movzx eax, byte [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L325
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
L325:
L320:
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
        jz L327
        mov eax, s_104
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L327:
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
        mov eax, s_105
        push eax
        mov eax, s_106
        push eax
        mov eax, s_107
        push eax
        mov eax, s_108
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_109
        push eax
        mov eax, s_106
        push eax
        mov eax, s_110
        push eax
        mov eax, s_111
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, s_112
        push eax
        mov eax, s_113
        push eax
        mov eax, s_114
        push eax
        mov eax, 0
        push eax
        mov eax, f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, s_115
        push eax
        mov eax, s_113
        push eax
        mov eax, s_116
        push eax
        mov eax, 0
        push eax
        mov eax, f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, s_117
        push eax
        mov eax, s_113
        push eax
        mov eax, s_118
        push eax
        mov eax, 0
        push eax
        mov eax, f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, s_119
        push eax
        mov eax, s_113
        push eax
        mov eax, s_120
        push eax
        mov eax, 0
        push eax
        mov eax, f_total
        push eax
        call f_put
        add esp, 20
        mov eax, s_121
        push eax
        mov eax, s_113
        push eax
        mov eax, s_122
        push eax
        mov eax, 0
        push eax
        mov eax, f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, s_123
        push eax
        mov eax, s_113
        push eax
        mov eax, s_124
        push eax
        mov eax, 0
        push eax
        mov eax, f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, s_125
        push eax
        mov eax, s_113
        push eax
        mov eax, s_126
        push eax
        mov eax, 0
        push eax
        mov eax, f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, s_72
        push eax
        mov eax, s_113
        push eax
        mov eax, s_127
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
        mov eax, s_128
        push eax
        call f_puts
        add esp, 4
        mov eax, s_0
        push eax
        call f_say
        add esp, 4
        mov eax, s_129
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_COUNT
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_130
        push eax
        call f_say
        add esp, 4
        mov eax, s_131
        push eax
        call f_puts
        add esp, 4
        mov ebx, g_TM_BYTES
        mov eax, dword [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, s_132
        push eax
        call f_say
        add esp, 4
        call f_selftest
L329:
        mov eax, s_133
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
        jz L331
        jmp L330
L331:
        jmp L329
L330:
        mov eax, s_134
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
s_24: db ': an object with no socket (show it, or read its meta).', 0
s_25: db 'Hello from an object of NinuxOS on ', 0
s_26: db 'Primes below 100:', 0
s_27: db 'Fibonacci:', 0
s_28: db '1 + 2 + ... + 100 = ', 0
s_29: db 'Ten discs of Hanoi moved in ', 0
s_30: db ' moves.', 0
s_31: db 'functional objects', 0
s_32: db 'Its letters in order: [', 0
s_33: db ']', 0
s_34: db 'A word of this machine: ', 0
s_35: db ' bits. 7 * -6 = ', 0
s_36: db ', 1 << 12 = ', 0
s_37: db ', 30000 >> 3 = ', 0
s_38: db ', 30000 // 7 = ', 0
s_39: db ', 30000 % 7 = ', 0
s_40: db ', 12 ^ 7 = ', 0
s_41: db ', ~12 = ', 0
s_42: db 'This machine runs code only from where nothing can be written: no object can come later.', 0
s_43: db 'Trainman has no bank to give now.', 0
s_44: db 'An object that comes now is to lie at ', 0
s_45: db '; ', 0
s_46: db ' bytes are free.', 0
s_47: db 'Send the object: two hex letters a byte, a full stop after the last.', 0
s_48: db 'That was too short to be an object.', 0
s_49: db 'Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full.', 0
s_50: db 'Taken into the cabinet: ', 0
s_51: db ', ', 0
s_52: db ' bytes.', 0
s_53: db 'No such object in the cabinet.', 0
s_54: db 'That object is part of the seed itself: it does not leave.', 0
s_55: db 'Gone from the cabinet; its bank is nobody', 39, 's again.', 0
s_56: db 'Trainman has no memory to give on this machine.', 0
s_57: db 'Three banks given: two to owner 7, one to owner 8.', 0
s_58: db 'An address inside the second is owner ', 0
s_59: db 39, 's. The third is handed over: now owner ', 0
s_60: db 39, 's.', 0
s_61: db 'Owner 7 asks for all there is: ', 0
s_62: db 'refused - a passenger gets a share of what is left, not all.', 0
s_63: db 'GIVEN - that is wrong.', 0
s_64: db 'The call of owner 7 ends: ', 0
s_65: db ' bank comes back.', 0
s_66: db 'Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:', 0
s_67: db ' faults found.', 0
s_68: db 'Set right, and owners 7 and 9 leave: ', 0
s_69: db ' faults. The row now:', 0
s_70: db '  ', 0
s_71: db 'Self-test: every program of the cabinet is called.', 0
s_72: db 'echo', 0
s_73: db 0
s_74: db 'help', 0
s_75: db 'list            the objects of the cabinet', 0
s_76: db 'show NAME       the DATA of an object, if it is a text', 0
s_77: db 'meta NAME       its META', 0
s_78: db 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_79: db 'selftest        every program called', 0
s_80: db 'room            where an object that comes later is to lie', 0
s_81: db 'load            an object taken from the serial line into the cabinet', 0
s_82: db 'drop NAME       an object that came later leaves; its bank is given back', 0
s_83: db 'banks           the whole memory, bank by bank: whose, what, until when', 0
s_84: db 'check           every bank looked at: heads, ends, and what nobody has', 0
s_85: db 'trainman        the conductor tried', 0
s_86: db 'off             the machine stops', 0
s_87: db 'list', 0
s_88: db 'selftest', 0
s_89: db 'off', 0
s_90: db 'room', 0
s_91: db 'load', 0
s_92: db 'drop', 0
s_93: db 'banks', 0
s_94: db 'check', 0
s_95: db ' faults in the row of banks.', 0
s_96: db 'trainman', 0
s_97: db 'show', 0
s_98: db 'meta', 0
s_99: db 'name:', 0
s_100: db '  type:', 0
s_101: db '  what:', 0
s_102: db 'That object has no text as DATA (it is a program: type its name).', 0
s_103: db 'run', 0
s_104: db 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_105: db 'readme', 0
s_106: db 'text', 0
s_107: db 'what this is', 0
s_108: db 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_109: db 'rules', 0
s_110: db 'the rules of the system', 0
s_111: db 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_112: db 'hello', 0
s_113: db 'app', 0
s_114: db 'a greeting', 0
s_115: db 'primes', 0
s_116: db 'the primes below 100', 0
s_117: db 'fib', 0
s_118: db '23 numbers of Fibonacci', 0
s_119: db 'total', 0
s_120: db '1 + 2 + ... + 100', 0
s_121: db 'hanoi', 0
s_122: db 'ten discs moved, the moves counted', 0
s_123: db 'sort', 0
s_124: db 'the letters of a text put in order', 0
s_125: db 'bits', 0
s_126: db 'the word of this machine and its arithmetic', 0
s_127: db 'what was typed, said back', 0
s_128: db 'NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_129: db 'Cabinet: ', 0
s_130: db ' objects. Type ', 39, 'help', 39, '.', 0
s_131: db 'Trainman holds ', 0
s_132: db ' bytes of memory: every one of them lies in a bank.', 0
s_133: db 'ninux> ', 0
s_134: db 'The machine stops.', 0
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
g_COUNT: resb 4
g_MOVES: resb 4
g_OWNER: resb 4
boot_stack: resb 65536
boot_stack_top:
bss_end:
