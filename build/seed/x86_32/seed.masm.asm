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
        mov eax, 2
        mov ebx, OFFSET g_OWNER
        mov DWORD PTR [ebx], eax
        call f_main
        jmp halted
f_tm_puts:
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
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
f_tm_putn:
        push ebp
        mov ebp, esp
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L3
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        xor eax, ebx
        push eax
        mov eax, 05B4Eh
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
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 05B4Eh
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+20]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+16]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+12]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, DWORD PTR [ebp+20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+20]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, DWORD PTR [ebp+20]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, 05D4Eh
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+24]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+12]
        mov DWORD PTR [ebp-8], eax
L5:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L7
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov BYTE PTR [ebx], al
L6:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 15
        pop ebx
        add eax, ebx
        push eax
        mov eax, -16
        pop ebx
        and eax, ebx
        mov ebx, OFFSET g_TM_FROM
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 16
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, -16
        pop ebx
        and eax, ebx
        mov ebx, OFFSET g_TM_BYTES
        mov DWORD PTR [ebx], eax
        mov eax, 0
        mov ebx, OFFSET g_TM_FAULTS
        mov DWORD PTR [ebx], eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0100h
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L8
        mov eax, 0
        mov ebx, OFFSET g_TM_BYTES
        mov DWORD PTR [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L8:
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 229
        push eax
        call f_tm_fill
        add esp, 12
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        mov eax, 0
        push eax
        call f_tm_write
        add esp, 20
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 05B4Eh
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L12
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L16
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 05D4Eh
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+8], eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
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
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-4], eax
L24:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L25
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L28:
        test eax, eax
        jz L26
        mov eax, DWORD PTR [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L26:
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-4], eax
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-8], eax
L29:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L31
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L31:
        test eax, eax
        jz L30
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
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
        jz L32
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L32:
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        jmp L29
L30:
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-8], eax
L34:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L36
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L36:
        test eax, eax
        jz L35
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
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
        jz L39
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L40
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_holds
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-8]
        mov DWORD PTR [ebp-4], eax
L37:
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        jmp L34
L35:
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L41
        mov eax, DWORD PTR [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L41:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 01000h
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, DWORD PTR [ebp+20]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L47
        mov eax, DWORD PTR [ebp+20]
        push eax
        mov eax, DWORD PTR [ebp+24]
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
        mov eax, DWORD PTR [ebp+20]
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-8], eax
L48:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L49
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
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
        jz L52
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L52
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L53
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        jmp L48
L49:
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-12]
        mov DWORD PTR [ebp-4], eax
L56:
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov DWORD PTR [ebp-20], eax
        mov eax, 0
        mov DWORD PTR [ebp-24], eax
        mov eax, 0
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-20]
        mov DWORD PTR [ebp-32], eax
L58:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L60
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 229
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L61
        mov eax, 1
        mov DWORD PTR [ebp-24], eax
L61:
L59:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-28], eax
        jmp L58
L60:
        mov eax, DWORD PTR [ebp-24]
        test eax, eax
        jz L63
        mov ebx, OFFSET g_TM_FAULTS
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, OFFSET g_TM_FAULTS
        mov DWORD PTR [ebx], eax
        mov eax, OFFSET s_1
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
L63:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L65
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_tm_write
        add esp, 20
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-16]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L69
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L69
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L72
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 8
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
        jz L72
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_tm_sound
        add esp, 4
L72:
        test eax, eax
        jz L70
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
L70:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L75
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 05D4Eh
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L75:
        test eax, eax
        jz L73
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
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
        mov eax, DWORD PTR [ebp-20]
        push eax
        call f_tm_sound
        add esp, 4
        test eax, eax
        jz L78
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L78:
        test eax, eax
        jz L76
        mov eax, DWORD PTR [ebp-20]
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
L76:
L73:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 229
        push eax
        call f_tm_fill
        add esp, 12
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp+12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L81
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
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
        jnz L81
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov DWORD PTR [ebx], eax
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L84
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L84
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, 3
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_seal
        add esp, 4
        pop ebx
        mov DWORD PTR [ebx], eax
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
L87:
        mov eax, DWORD PTR [ebp-8]
        test eax, eax
        jz L89
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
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
        mov DWORD PTR [ebp-8], eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L90:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L91
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+12]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L94
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L95
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L95:
L94:
        test eax, eax
        jz L92
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        call f_tm_take
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
        jmp L91
L92:
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-12], eax
        jmp L90
L91:
        jmp L87
L88:
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+8]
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
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L100
        mov eax, OFFSET s_2
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L100:
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-4], eax
L102:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L103
        mov eax, OFFSET s_3
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, OFFSET s_4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, OFFSET s_5
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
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
        jz L104
        mov eax, OFFSET s_6
        push eax
        call f_tm_puts
        add esp, 4
        jmp L105
L104:
        mov eax, OFFSET s_7
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L106
        mov eax, OFFSET s_8
        jmp L107
L106:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L108
        mov eax, OFFSET s_9
        jmp L109
L108:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L110
        mov eax, OFFSET s_10
        jmp L111
L110:
        mov eax, OFFSET s_11
L111:
L109:
L107:
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L112
        mov eax, OFFSET s_12
        jmp L113
L112:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L114
        mov eax, OFFSET s_13
        jmp L115
L114:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L116
        mov eax, OFFSET s_14
        jmp L117
L116:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L118
        mov eax, OFFSET s_15
        jmp L119
L118:
        mov eax, OFFSET s_16
L119:
L117:
L115:
L113:
        push eax
        call f_tm_puts
        add esp, 4
L105:
        call f_tm_nl
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-4], eax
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L120:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L122
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L122:
        test eax, eax
        jz L121
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, OFFSET s_17
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 05B4Eh
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jnz L127
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, OFFSET s_18
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        mov eax, DWORD PTR [ebp-4]
        mov esp, ebp
        pop ebp
        ret
L125:
        mov eax, OFFSET s_19
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, OFFSET s_20
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        jmp L124
L123:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 8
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
        jz L128
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_inside
        add esp, 4
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_holds
        add esp, 4
        mov DWORD PTR [ebp-24], eax
        mov eax, 0
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-24]
        mov DWORD PTR [ebp-32], eax
L130:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L132
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 229
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L133
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, OFFSET s_21
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        add eax, ebx
        push eax
        mov ebx, OFFSET g_TM_FROM
        mov eax, DWORD PTR [ebx]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, OFFSET s_22
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
        jmp L132
L133:
L131:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-28], eax
        jmp L130
L132:
L128:
L124:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_next
        add esp, 4
        mov DWORD PTR [ebp-12], eax
        jmp L120
L121:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L135
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        mov eax, OFFSET s_23
        push eax
        call f_tm_puts
        add esp, 4
        call f_tm_nl
L135:
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L138
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        call rt_putc
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+8], eax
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
        jz L139
        mov eax, 45
        call rt_putc
        mov eax, DWORD PTR [ebp+8]
        neg eax
        mov DWORD PTR [ebp+8], eax
L139:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L141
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
L141:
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
L143:
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L145
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L145:
        test eax, eax
        jz L144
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
        jmp L143
L144:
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
L146:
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
        jz L147
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L146
L147:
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
L148:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L150
        mov eax, 32
        call rt_putc
L149:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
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
L153:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L155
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
        jz L156
        mov eax, DWORD PTR [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L156:
L154:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        jz L158
        mov eax, DWORD PTR [ebp+12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_24
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L158:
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
        mov eax, OFFSET s_25
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_22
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
        mov eax, OFFSET s_26
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov DWORD PTR [ebp-4], eax
        mov eax, 100
        mov DWORD PTR [ebp-16], eax
L160:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L162
        mov eax, 2
        mov DWORD PTR [ebp-8], eax
        mov eax, 1
        mov DWORD PTR [ebp-12], eax
L163:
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
        jz L164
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
        jz L165
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
        jmp L164
L165:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L163
L164:
        mov eax, DWORD PTR [ebp-12]
        test eax, eax
        jz L167
        mov eax, 32
        call rt_putc
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_putn
        add esp, 4
L167:
L161:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_27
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
L169:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L171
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
L170:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
        mov eax, 101
        mov DWORD PTR [ebp-12], eax
L172:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L174
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L173:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L172
L174:
        mov eax, OFFSET s_28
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
        jz L175
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L175:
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
        mov eax, OFFSET s_29
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_MOVES
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_30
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
        jz L177
        mov eax, OFFSET s_31
        mov DWORD PTR [ebp+8], eax
L177:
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
        jz L179
        mov eax, 31
        mov DWORD PTR [ebp-4], eax
L179:
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-20], eax
L181:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L183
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
L182:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L181
L183:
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
L184:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L186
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
L187:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L189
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
        jz L190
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
L190:
L188:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L187
L189:
L185:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L184
L186:
        mov eax, OFFSET s_32
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_33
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
        mov eax, OFFSET s_34
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_35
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
        mov eax, OFFSET s_36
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
        mov eax, OFFSET s_37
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
        mov eax, OFFSET s_38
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
        mov eax, OFFSET s_39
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
        mov eax, OFFSET s_40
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
        mov eax, OFFSET s_41
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        not eax
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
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
f_room:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L192
        mov eax, OFFSET s_42
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L192:
        call f_tm_largest
        mov DWORD PTR [ebp-4], eax
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L194
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_holds
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        mov ebx, OFFSET g_OWNER
        mov eax, DWORD PTR [ebx]
        push eax
        call f_tm_may
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L196
        mov ebx, OFFSET g_OWNER
        mov eax, DWORD PTR [ebx]
        push eax
        call f_tm_may
        add esp, 4
        mov DWORD PTR [ebp-8], eax
L196:
L194:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 64
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L198
        mov eax, OFFSET s_43
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L198:
        mov eax, OFFSET s_44
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_45
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_46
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
L200:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L201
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
        jz L202
        jmp L200
L202:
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
        jz L206
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 57
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L206:
        test eax, eax
        jz L204
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L205
L204:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 97
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L209
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 102
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L209:
        test eax, eax
        jz L207
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 87
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L208
L207:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L212
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 70
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L212:
        test eax, eax
        jz L210
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 55
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L211
L210:
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L215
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
L215:
        jmp L200
L201:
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
        sub esp, 36
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, OFFSET s_47
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
L219:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L220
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
        jz L221
        mov eax, OFFSET s_48
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L221:
        mov eax, OFFSET b_HEADBUF
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L219
L220:
        mov eax, OFFSET b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-12], eax
        mov eax, OFFSET b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-16], eax
        mov eax, OFFSET b_HEADBUF
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 79
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L223
        mov eax, OFFSET b_HEADBUF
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
        jz L223
        mov eax, OFFSET b_HEADBUF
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
        jz L223
        mov eax, OFFSET b_HEADBUF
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
L223:
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        test eax, eax
        jz L224
        mov eax, OFFSET b_HEADBUF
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
        test eax, eax
        jz L224
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L224
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L224
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L224:
        mov DWORD PTR [ebp-20], eax
        mov eax, 0
        mov DWORD PTR [ebp-24], eax
        mov eax, DWORD PTR [ebp-20]
        test eax, eax
        jz L225
        mov ebx, OFFSET g_OWNER
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        push eax
        mov eax, 4
        push eax
        mov eax, OFFSET b_HEADBUF
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_give
        add esp, 20
        mov DWORD PTR [ebp-24], eax
L225:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L227
        mov eax, 0
        mov DWORD PTR [ebp-32], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-36], eax
L229:
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L231
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        add eax, ebx
        push eax
        mov eax, OFFSET b_HEADBUF
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        add eax, ebx
        movzx eax, BYTE PTR [eax]
        pop ebx
        mov BYTE PTR [ebx], al
L230:
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-32], eax
        jmp L229
L231:
L227:
L232:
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
        jz L234
        jmp L233
L234:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L238
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L238:
        test eax, eax
        jz L236
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        mov BYTE PTR [ebx], al
L236:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L232
L233:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L241
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L241:
        test eax, eax
        jz L239
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L242
        mov eax, DWORD PTR [ebp-24]
        push eax
        call f_tm_take
        add esp, 4
L242:
        mov eax, OFFSET s_49
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L239:
        mov eax, DWORD PTR [ebp-24]
        push eax
        call f_tm_lock
        add esp, 4
        mov eax, DWORD PTR [ebp-24]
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
        mov eax, DWORD PTR [ebp-24]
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
        mov eax, DWORD PTR [ebp-24]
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
        mov eax, DWORD PTR [ebp-24]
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
        mov eax, DWORD PTR [ebp-24]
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
        mov ebx, OFFSET g_OWNER
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, OFFSET g_OWNER
        mov DWORD PTR [ebx], eax
        mov eax, OFFSET s_50
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-24]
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
        mov eax, OFFSET s_51
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_52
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_find
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L244
        mov eax, OFFSET s_53
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L244:
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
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
        jz L246
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_whose
        add esp, 4
        mov DWORD PTR [ebp-8], eax
L246:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L248
        mov eax, OFFSET s_54
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L248:
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, OFFSET b_CAB
        push eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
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
        mov DWORD PTR [ebp-12], eax
L250:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L251
        mov eax, 0
        mov DWORD PTR [ebp-16], eax
        mov eax, 5
        mov DWORD PTR [ebp-20], eax
L252:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L254
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 5
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        mov DWORD PTR [ebx], eax
L253:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L252
L254:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L250
L251:
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov ebx, OFFSET g_COUNT
        mov DWORD PTR [ebx], eax
        mov eax, OFFSET s_55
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
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L255
        mov eax, OFFSET s_56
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 7
        push eax
        mov eax, 03E8h
        push eax
        mov eax, 2
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        call f_tm_give
        add esp, 20
        mov DWORD PTR [ebp-8], eax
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
        mov DWORD PTR [ebp-12], eax
        mov eax, OFFSET s_57
        push eax
        call f_say
        add esp, 4
        call f_tm_list
        mov eax, OFFSET s_58
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, OFFSET s_59
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 9
        push eax
        call f_tm_hand
        add esp, 8
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_tm_whose
        add esp, 4
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_60
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_61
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
        mov eax, OFFSET s_62
        push eax
        call f_say
        add esp, 4
        jmp L258
L257:
        mov eax, OFFSET s_63
        push eax
        call f_say
        add esp, 4
L258:
        mov eax, OFFSET s_64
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
        mov eax, OFFSET s_65
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_66
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        add eax, ebx
        push eax
        mov eax, 4
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-20], eax
        call f_tm_largest
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, 40
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-24], eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 0
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        mov BYTE PTR [ebx], al
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_67
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 05D4Eh
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 229
        pop ebx
        mov BYTE PTR [ebx], al
        mov eax, 7
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, 9
        push eax
        call f_tm_leave
        add esp, 4
        mov eax, OFFSET s_68
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_69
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
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L259:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L261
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
        mov eax, OFFSET s_70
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
L260:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_71
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L262:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L264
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
        jz L267
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, OFFSET s_72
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
        mov eax, OFFSET s_70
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
        mov eax, OFFSET s_73
        push eax
        call f_run
        add esp, 8
L265:
L263:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov DWORD PTR [ebp-4], eax
L268:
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
        jz L270
        jmp L268
L270:
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L276
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L276:
        test eax, eax
        jz L274
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L277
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
L277:
        jmp L268
L274:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L281
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L281:
        test eax, eax
        jz L279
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
L279:
        jmp L268
L269:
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
L282:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L284
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L284:
        test eax, eax
        jz L283
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L282
L283:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L285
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
L287:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L288
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L287
L288:
L285:
        mov eax, OFFSET b_LINE
        movzx eax, BYTE PTR [eax]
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_74
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L291
        mov eax, OFFSET s_75
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_76
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_77
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_78
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_79
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_80
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_81
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_82
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_83
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_84
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_85
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_86
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L291:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_87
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_88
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_89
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_90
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_91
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_92
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L303
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_drop
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L303:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_93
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_94
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L307
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_95
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L307:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_96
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_97
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L313
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_98
        push eax
        call f_same
        add esp, 8
L313:
        test eax, eax
        jz L311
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
        jz L314
        mov eax, OFFSET s_53
        push eax
        call f_say
        add esp, 4
        jmp L315
L314:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_98
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L316
        mov eax, OFFSET s_99
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_100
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
        mov eax, OFFSET s_101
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
        jmp L317
L316:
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
        jz L318
        mov eax, OFFSET s_102
        push eax
        call f_say
        add esp, 4
        jmp L319
L318:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, OFFSET b_LINE
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_103
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L320
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-8], eax
L322:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L324
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L324:
        test eax, eax
        jz L323
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L322
L323:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L325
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
L325:
L320:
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
        jz L327
        mov eax, OFFSET s_104
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L327:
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
        mov eax, OFFSET s_105
        push eax
        mov eax, OFFSET s_106
        push eax
        mov eax, OFFSET s_107
        push eax
        mov eax, OFFSET s_108
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_109
        push eax
        mov eax, OFFSET s_106
        push eax
        mov eax, OFFSET s_110
        push eax
        mov eax, OFFSET s_111
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_112
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_114
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_115
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_116
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_117
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_118
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_119
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_120
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_total
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_121
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_122
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_123
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_124
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_125
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_126
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_72
        push eax
        mov eax, OFFSET s_113
        push eax
        mov eax, OFFSET s_127
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_echo
        push eax
        call f_put
        add esp, 20
        call f_nl
        mov eax, OFFSET b_SLOTS
        push eax
        mov eax, 040000h
        push eax
        call f_tm_start
        add esp, 8
        mov eax, OFFSET s_128
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_129
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_130
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_131
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_132
        push eax
        call f_say
        add esp, 4
        call f_selftest
L329:
        mov eax, OFFSET s_133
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
        mov eax, OFFSET s_134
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
s_1 DB 'Trainman: memory nobody had was written to; the bank is cleared and given.', 0
s_2 DB '  Trainman has no memory to give on this machine.', 0
s_3 DB '  at ', 0
s_4 DB ': ', 0
s_5 DB ' bytes, ', 0
s_6 DB 'nobody', 39, 's', 0
s_7 DB 'owner ', 0
s_8 DB ', code', 0
s_9 DB ', data', 0
s_10 DB ', code locked', 0
s_11 DB ', ?', 0
s_12 DB ', to the end of the call', 0
s_13 DB ', to the end of the program', 0
s_14 DB ', until given back', 0
s_15 DB ', for good', 0
s_16 DB ', no ticket', 0
s_17 DB '  the bank at ', 0
s_18 DB ': its head was written over - the row cannot be walked past it.', 0
s_19 DB ': its end was written over (owner ', 0
s_20 DB ' ran past what he was given).', 0
s_21 DB '  memory nobody has was written to, at ', 0
s_22 DB '.', 0
s_23 DB '  the banks do not add up to the memory taken.', 0
s_24 DB ': an object with no socket (show it, or read its meta).', 0
s_25 DB 'Hello from an object of NinuxOS on ', 0
s_26 DB 'Primes below 100:', 0
s_27 DB 'Fibonacci:', 0
s_28 DB '1 + 2 + ... + 100 = ', 0
s_29 DB 'Ten discs of Hanoi moved in ', 0
s_30 DB ' moves.', 0
s_31 DB 'functional objects', 0
s_32 DB 'Its letters in order: [', 0
s_33 DB ']', 0
s_34 DB 'A word of this machine: ', 0
s_35 DB ' bits. 7 * -6 = ', 0
s_36 DB ', 1 << 12 = ', 0
s_37 DB ', 30000 >> 3 = ', 0
s_38 DB ', 30000 // 7 = ', 0
s_39 DB ', 30000 % 7 = ', 0
s_40 DB ', 12 ^ 7 = ', 0
s_41 DB ', ~12 = ', 0
s_42 DB 'This machine runs code only from where nothing can be written: no object can come later.', 0
s_43 DB 'Trainman has no bank to give now.', 0
s_44 DB 'An object that comes now is to lie at ', 0
s_45 DB '; ', 0
s_46 DB ' bytes are free.', 0
s_47 DB 'Send the object: two hex letters a byte, a full stop after the last.', 0
s_48 DB 'That was too short to be an object.', 0
s_49 DB 'Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full.', 0
s_50 DB 'Taken into the cabinet: ', 0
s_51 DB ', ', 0
s_52 DB ' bytes.', 0
s_53 DB 'No such object in the cabinet.', 0
s_54 DB 'That object is part of the seed itself: it does not leave.', 0
s_55 DB 'Gone from the cabinet; its bank is nobody', 39, 's again.', 0
s_56 DB 'Trainman has no memory to give on this machine.', 0
s_57 DB 'Three banks given: two to owner 7, one to owner 8.', 0
s_58 DB 'An address inside the second is owner ', 0
s_59 DB 39, 's. The third is handed over: now owner ', 0
s_60 DB 39, 's.', 0
s_61 DB 'Owner 7 asks for all there is: ', 0
s_62 DB 'refused - a passenger gets a share of what is left, not all.', 0
s_63 DB 'GIVEN - that is wrong.', 0
s_64 DB 'The call of owner 7 ends: ', 0
s_65 DB ' bank comes back.', 0
s_66 DB 'Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:', 0
s_67 DB ' faults found.', 0
s_68 DB 'Set right, and owners 7 and 9 leave: ', 0
s_69 DB ' faults. The row now:', 0
s_70 DB '  ', 0
s_71 DB 'Self-test: every program of the cabinet is called.', 0
s_72 DB 'echo', 0
s_73 DB 0
s_74 DB 'help', 0
s_75 DB 'list            the objects of the cabinet', 0
s_76 DB 'show NAME       the DATA of an object, if it is a text', 0
s_77 DB 'meta NAME       its META', 0
s_78 DB 'NAME [text]     the object called through its socket (also: run NAME)', 0
s_79 DB 'selftest        every program called', 0
s_80 DB 'room            where an object that comes later is to lie', 0
s_81 DB 'load            an object taken from the serial line into the cabinet', 0
s_82 DB 'drop NAME       an object that came later leaves; its bank is given back', 0
s_83 DB 'banks           the whole memory, bank by bank: whose, what, until when', 0
s_84 DB 'check           every bank looked at: heads, ends, and what nobody has', 0
s_85 DB 'trainman        the conductor tried', 0
s_86 DB 'off             the machine stops', 0
s_87 DB 'list', 0
s_88 DB 'selftest', 0
s_89 DB 'off', 0
s_90 DB 'room', 0
s_91 DB 'load', 0
s_92 DB 'drop', 0
s_93 DB 'banks', 0
s_94 DB 'check', 0
s_95 DB ' faults in the row of banks.', 0
s_96 DB 'trainman', 0
s_97 DB 'show', 0
s_98 DB 'meta', 0
s_99 DB 'name:', 0
s_100 DB '  type:', 0
s_101 DB '  what:', 0
s_102 DB 'That object has no text as DATA (it is a program: type its name).', 0
s_103 DB 'run', 0
s_104 DB 'Not a word of the shell and not an object of the cabinet (', 39, 'help', 39, ' lists the words).', 0
s_105 DB 'readme', 0
s_106 DB 'text', 0
s_107 DB 'what this is', 0
s_108 DB 'The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine.', 0
s_109 DB 'rules', 0
s_110 DB 'the rules of the system', 0
s_111 DB 'Objects, not files. Open by presumption. Nothing between the user and what the machine can do.', 0
s_112 DB 'hello', 0
s_113 DB 'app', 0
s_114 DB 'a greeting', 0
s_115 DB 'primes', 0
s_116 DB 'the primes below 100', 0
s_117 DB 'fib', 0
s_118 DB '23 numbers of Fibonacci', 0
s_119 DB 'total', 0
s_120 DB '1 + 2 + ... + 100', 0
s_121 DB 'hanoi', 0
s_122 DB 'ten discs moved, the moves counted', 0
s_123 DB 'sort', 0
s_124 DB 'the letters of a text put in order', 0
s_125 DB 'bits', 0
s_126 DB 'the word of this machine and its arithmetic', 0
s_127 DB 'what was typed, said back', 0
s_128 DB 'NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on ', 0
s_129 DB 'Cabinet: ', 0
s_130 DB ' objects. Type ', 39, 'help', 39, '.', 0
s_131 DB 'Trainman holds ', 0
s_132 DB ' bytes of memory: every one of them lies in a bank.', 0
s_133 DB 'ninux> ', 0
s_134 DB 'The machine stops.', 0
load_end:

.data?
b_CAB DB 320 DUP (?)
b_LINE DB 80 DUP (?)
b_WORK DB 32 DUP (?)
b_SLOTS DB 262144 DUP (?)
b_HEADBUF DB 80 DUP (?)
g_TM_FROM DB 4 DUP (?)
g_TM_BYTES DB 4 DUP (?)
g_TM_FAULTS DB 4 DUP (?)
g_COUNT DB 4 DUP (?)
g_MOVES DB 4 DUP (?)
g_OWNER DB 4 DUP (?)
boot_stack DB 65536 DUP (?)
boot_stack_top:
bss_end:
END
