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
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, 0x5B4E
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
        mov eax, 0x5D4E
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
        mov eax, 0x100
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
        mov eax, 0x5B4E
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
        mov eax, 0x1000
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
        mov eax, 0x5D4E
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
        mov eax, 0x5B4E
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
f_vt_at:
        push ebp
        mov ebp, esp
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 3
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 3
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0x7B56
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, 0
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp+24]
        push eax
        mov eax, DWORD PTR [ebp+20]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp+16]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+12]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp+20]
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
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_vt_at
        add esp, 8
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+8]
        pop ebx
        mov DWORD PTR [ebx], eax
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
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_vt_at
        add esp, 8
        push eax
        mov eax, 12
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
f_vt_row:
        push ebp
        mov ebp, esp
        sub esp, 8
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_vt_get
        add esp, 8
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L141
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_whose
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp+8]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L144
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_inside
        add esp, 4
        push eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_tm_whose
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_tm_find
        add esp, 4
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L147
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L147
        mov eax, DWORD PTR [ebp-8]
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
        jnz L147
        mov eax, DWORD PTR [ebp+8]
        mov eax, DWORD PTR [eax]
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp-8]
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
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-12]
        mov DWORD PTR [ebp-40], eax
L151:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L153
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-24], eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-32], eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L156
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 15
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L156:
        test eax, eax
        jz L154
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L154:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L157
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jnz L161
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L161:
        test eax, eax
        jz L159
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L159:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L164
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jnz L165
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
L165:
L164:
        test eax, eax
        jz L162
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L162:
L157:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L166
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        mov DWORD PTR [ebp-36], eax
        mov eax, DWORD PTR [ebp-36]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L170
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L170:
        test eax, eax
        jz L168
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov esp, ebp
        pop ebp
        ret
L168:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L173
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_vt_row
        add esp, 12
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L173:
        test eax, eax
        jz L171
        mov eax, DWORD PTR [ebp-16]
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
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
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
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_vt_get
        add esp, 8
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_vt_get
        add esp, 8
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L178
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-24], eax
        mov eax, 0
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp+16]
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp+8]
        push eax
        call f_vt_row
        add esp, 12
        mov DWORD PTR [ebp-40], eax
L180:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, DWORD PTR [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L182
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-32], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L183
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, -1
        pop ebx
        xor eax, ebx
        mov DWORD PTR [ebp-32], eax
        jmp L184
L183:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-36], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L185
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        and eax, ebx
        mov DWORD PTR [ebp-32], eax
        jmp L186
L185:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 12
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L187
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        or eax, ebx
        mov DWORD PTR [ebp-32], eax
        jmp L188
L187:
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        xor eax, ebx
        mov DWORD PTR [ebp-32], eax
L188:
L186:
L184:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        mov DWORD PTR [ebx], eax
L181:
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-28], eax
        jmp L180
L182:
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L178:
        mov eax, 0
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L189
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        and eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L190
L189:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L191
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        or eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L192
L191:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L193
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        xor eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L194
L193:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L195
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, -1
        pop ebx
        xor eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L196
L195:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 6
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L197
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L198
L197:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 7
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L199
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-20], eax
        jmp L200
L199:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L201
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L203
        mov eax, 1
        mov DWORD PTR [ebp-20], eax
L203:
        jmp L202
L201:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L205
        mov eax, DWORD PTR [ebp-16]
        mov DWORD PTR [ebp-20], eax
L205:
L202:
L200:
L198:
L196:
L194:
L192:
L190:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        mov DWORD PTR [ebx], eax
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
        mov eax, DWORD PTR [ebp+12]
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
        mov ebx, OFFSET g_VT_REFUSED
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov ebx, OFFSET g_VT_REFUSED
        mov DWORD PTR [ebx], eax
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L207:
        mov eax, DWORD PTR [ebp+12]
        push eax
        call f_tm_whose
        add esp, 4
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-8], eax
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp+8]
        mov DWORD PTR [ebp-24], eax
L209:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L211
        mov eax, 0
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-8]
        mov DWORD PTR [ebp-28], eax
L212:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L214
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_vt_work
        add esp, 12
L213:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L212
L214:
        mov eax, 0
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-8]
        mov DWORD PTR [ebp-32], eax
L215:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-32]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L217
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L218
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_vt_get
        add esp, 8
        pop ebx
        mov DWORD PTR [ebx], eax
L218:
L216:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L215
L217:
        mov eax, 0
        mov DWORD PTR [ebp-16], eax
        mov eax, DWORD PTR [ebp-8]
        mov DWORD PTR [ebp-36], eax
L220:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L222
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L223
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 16
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        mov DWORD PTR [ebx], eax
L223:
L221:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L220
L222:
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp+12]
        push eax
        mov eax, 8
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        pop ebx
        mov DWORD PTR [ebx], eax
L210:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L225
        mov eax, OFFSET s_24
        mov esp, ebp
        pop ebp
        ret
L225:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L227
        mov eax, OFFSET s_25
        mov esp, ebp
        pop ebp
        ret
L227:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L229
        mov eax, OFFSET s_26
        mov esp, ebp
        pop ebp
        ret
L229:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 3
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L231
        mov eax, OFFSET s_27
        mov esp, ebp
        pop ebp
        ret
L231:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L233
        mov eax, OFFSET s_28
        mov esp, ebp
        pop ebp
        ret
L233:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L235
        mov eax, OFFSET s_29
        mov esp, ebp
        pop ebp
        ret
L235:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 6
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L237
        mov eax, OFFSET s_30
        mov esp, ebp
        pop ebp
        ret
L237:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 7
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L239
        mov eax, OFFSET s_31
        mov esp, ebp
        pop ebp
        ret
L239:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L241
        mov eax, OFFSET s_32
        mov esp, ebp
        pop ebp
        ret
L241:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 9
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L243
        mov eax, OFFSET s_33
        mov esp, ebp
        pop ebp
        ret
L243:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L245
        mov eax, OFFSET s_34
        mov esp, ebp
        pop ebp
        ret
L245:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L247
        mov eax, OFFSET s_35
        mov esp, ebp
        pop ebp
        ret
L247:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 12
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L249
        mov eax, OFFSET s_36
        mov esp, ebp
        pop ebp
        ret
L249:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 13
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L251
        mov eax, OFFSET s_37
        mov esp, ebp
        pop ebp
        ret
L251:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L253
        mov eax, OFFSET s_38
        mov esp, ebp
        pop ebp
        ret
L253:
        mov eax, OFFSET s_39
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
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-4], eax
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-20], eax
L255:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L257
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_vt_at
        add esp, 8
        mov DWORD PTR [ebp-12], eax
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        mov DWORD PTR [ebp-16], eax
        mov eax, OFFSET s_40
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, OFFSET s_4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_vt_name
        add esp, 4
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L258
        mov eax, OFFSET s_41
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 4
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_putn
        add esp, 4
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 5
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L262
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L262
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 14
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L262:
        test eax, eax
        jz L260
        mov eax, OFFSET s_42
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
L260:
L258:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 11
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L263
        mov eax, OFFSET s_43
        push eax
        call f_tm_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_tm_putn
        add esp, 4
L263:
        call f_tm_nl
L256:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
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
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L266
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        call rt_putc
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp+8], eax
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
        jz L267
        mov eax, 45
        call rt_putc
        mov eax, DWORD PTR [ebp+8]
        neg eax
        mov DWORD PTR [ebp+8], eax
L267:
        mov eax, DWORD PTR [ebp+8]
        push eax
        mov eax, 10
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L269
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
L269:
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
L271:
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L273
        mov eax, DWORD PTR [ebp+12]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp+8]
        movzx eax, BYTE PTR [eax]
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L273:
        test eax, eax
        jz L272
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
        jmp L271
L272:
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
L274:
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
        jz L275
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L274
L275:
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
L276:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L278
        mov eax, 32
        call rt_putc
L277:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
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
L281:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L283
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
        jz L284
        mov eax, DWORD PTR [ebp-8]
        mov esp, ebp
        pop ebp
        ret
L284:
L282:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        jz L286
        mov eax, DWORD PTR [ebp+12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_44
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L286:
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
        mov eax, OFFSET s_45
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
        mov eax, OFFSET s_46
        push eax
        call f_puts
        add esp, 4
        mov eax, 2
        mov DWORD PTR [ebp-4], eax
        mov eax, 100
        mov DWORD PTR [ebp-16], eax
L288:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-16]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L290
        mov eax, 2
        mov DWORD PTR [ebp-8], eax
        mov eax, 1
        mov DWORD PTR [ebp-12], eax
L291:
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
        jz L292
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
        jz L293
        mov eax, 0
        mov DWORD PTR [ebp-12], eax
        jmp L292
L293:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L291
L292:
        mov eax, DWORD PTR [ebp-12]
        test eax, eax
        jz L295
        mov eax, 32
        call rt_putc
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_putn
        add esp, 4
L295:
L289:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_47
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
L297:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L299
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
L298:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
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
        mov DWORD PTR [ebp-4], eax
        mov eax, 1
        mov DWORD PTR [ebp-8], eax
        mov eax, 101
        mov DWORD PTR [ebp-12], eax
L300:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L302
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
L301:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L300
L302:
        mov eax, OFFSET s_48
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
        jz L303
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L303:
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
        mov eax, OFFSET s_49
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_MOVES
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_50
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
        jz L305
        mov eax, OFFSET s_51
        mov DWORD PTR [ebp+8], eax
L305:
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
        jz L307
        mov eax, 31
        mov DWORD PTR [ebp-4], eax
L307:
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-20], eax
L309:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L311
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
L310:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L309
L311:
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
L312:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-24]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L314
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
L315:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L317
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
        jz L318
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
L318:
L316:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-12], eax
        jmp L315
L317:
L313:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L312
L314:
        mov eax, OFFSET s_52
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET b_WORK
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_53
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
        mov eax, OFFSET s_54
        push eax
        call f_puts
        add esp, 4
        mov eax, 32
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_55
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
        mov eax, OFFSET s_56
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
        mov eax, OFFSET s_57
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
        mov eax, OFFSET s_58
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
        mov eax, OFFSET s_59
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
        mov eax, OFFSET s_60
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
        mov eax, OFFSET s_61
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
        jz L320
        mov eax, OFFSET s_62
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L320:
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
        jz L322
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
        jz L324
        mov ebx, OFFSET g_OWNER
        mov eax, DWORD PTR [ebx]
        push eax
        call f_tm_may
        add esp, 4
        mov DWORD PTR [ebp-8], eax
L324:
L322:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 64
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L326
        mov eax, OFFSET s_63
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L326:
        mov eax, OFFSET s_64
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
        mov eax, OFFSET s_65
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_66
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
L328:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L329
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
        jz L330
        jmp L328
L330:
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
        jz L334
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 57
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L334:
        test eax, eax
        jz L332
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 48
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L333
L332:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 97
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L337
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 102
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L337:
        test eax, eax
        jz L335
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 87
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L336
L335:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 65
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L340
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 70
        pop ebx
        cmp ebx, eax
        setle al
        movzx eax, al
L340:
        test eax, eax
        jz L338
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 55
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L339
L338:
        mov eax, DWORD PTR [ebp-12]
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
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L343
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
L343:
        jmp L328
L329:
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
        jz L345
        call f_room
        mov esp, ebp
        pop ebp
        ret
L345:
        mov eax, 40
        mov DWORD PTR [ebp-4], eax
        mov eax, OFFSET s_67
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-8], eax
L347:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L348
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
        jz L349
        mov eax, OFFSET s_68
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L349:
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
        jmp L347
L348:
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
        jz L351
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
        jz L351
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
        jz L351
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
L351:
        mov DWORD PTR [ebp-20], eax
        mov eax, DWORD PTR [ebp-20]
        test eax, eax
        jz L352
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
        jz L352
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-4]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L352
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L352
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 16
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L352:
        mov DWORD PTR [ebp-20], eax
        mov eax, 0
        mov DWORD PTR [ebp-24], eax
        mov eax, DWORD PTR [ebp-20]
        test eax, eax
        jz L353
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
L353:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L355
        mov eax, 0
        mov DWORD PTR [ebp-32], eax
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-36], eax
L357:
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, DWORD PTR [ebp-36]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L359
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
L358:
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-32], eax
        jmp L357
L359:
L355:
L360:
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
        jz L362
        jmp L361
L362:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L366
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L366:
        test eax, eax
        jz L364
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-8]
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-28]
        pop ebx
        mov BYTE PTR [ebx], al
L364:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-8], eax
        jmp L360
L361:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L369
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L369:
        test eax, eax
        jz L367
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L370
        mov eax, DWORD PTR [ebp-24]
        push eax
        call f_tm_take
        add esp, 4
L370:
        mov eax, OFFSET s_69
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L367:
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
        mov eax, OFFSET s_70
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
        mov eax, OFFSET s_71
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_72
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
        jz L372
        mov eax, OFFSET s_73
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L372:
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
        jz L374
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
L374:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 2
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L376
        mov eax, OFFSET s_74
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L376:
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
L378:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L379
        mov eax, 0
        mov DWORD PTR [ebp-16], eax
        mov eax, 5
        mov DWORD PTR [ebp-20], eax
L380:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-20]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L382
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
L381:
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-16], eax
        jmp L380
L382:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 20
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L378
L379:
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 1
        pop ebx
        sub ebx, eax
        mov eax, ebx
        mov ebx, OFFSET g_COUNT
        mov DWORD PTR [ebx], eax
        mov eax, OFFSET s_75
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
        jz L383
        mov eax, OFFSET s_76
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
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_77
        push eax
        call f_say
        add esp, 4
        call f_tm_list
        mov eax, OFFSET s_78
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
        mov eax, OFFSET s_79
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
        mov eax, OFFSET s_80
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_81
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
        mov eax, OFFSET s_82
        push eax
        call f_say
        add esp, 4
        jmp L386
L385:
        mov eax, OFFSET s_83
        push eax
        call f_say
        add esp, 4
L386:
        mov eax, OFFSET s_84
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
        mov eax, OFFSET s_85
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_86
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
        mov eax, OFFSET s_87
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 0x5D4E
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
        mov eax, OFFSET s_88
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_89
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
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L387
        mov eax, OFFSET s_90
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov esp, ebp
        pop ebp
        ret
L387:
        mov eax, OFFSET s_91
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        mov eax, 8
        push eax
        call f_vt_new
        add esp, 8
        mov DWORD PTR [ebp-4], eax
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 2
        push eax
        mov eax, 1
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_vt_list
        add esp, 4
        mov eax, OFFSET s_92
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_93
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 7
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        push eax
        mov eax, 12
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        push eax
        mov eax, 10
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 2
        push eax
        mov eax, 0
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, OFFSET s_94
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 4
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_95
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 7
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
        push eax
        call f_say
        add esp, 4
        mov eax, 7
        push eax
        mov eax, 3
        push eax
        call f_vt_new
        add esp, 8
        mov DWORD PTR [ebp-8], eax
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 0
        push eax
        mov eax, 3
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 10
        push eax
        call f_vt_run
        add esp, 8
        mov eax, OFFSET s_96
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 1
        push eax
        call f_vt_get
        add esp, 8
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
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
        mov DWORD PTR [ebp-12], eax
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
        mov DWORD PTR [ebp-16], eax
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
        mov DWORD PTR [ebp-20], eax
        mov eax, 0
        mov DWORD PTR [ebp-24], eax
        mov eax, 8
        mov DWORD PTR [ebp-40], eax
L389:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-40]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L391
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 5
        pop ebx
        imul eax, ebx
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        pop ebx
        mov DWORD PTR [ebx], eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        push eax
        mov eax, 255
        push eax
        mov eax, DWORD PTR [ebp-24]
        pop ebx
        sub ebx, eax
        mov eax, ebx
        pop ebx
        mov DWORD PTR [ebx], eax
L390:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-24], eax
        jmp L389
L391:
        mov eax, 7
        push eax
        mov eax, 3
        push eax
        call f_vt_new
        add esp, 8
        mov DWORD PTR [ebp-28], eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 0
        push eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-28]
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
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 2
        push eax
        mov eax, DWORD PTR [ebp-20]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        push eax
        call f_vt_run
        add esp, 8
        mov eax, 0
        mov DWORD PTR [ebp-32], eax
        mov eax, 0
        mov DWORD PTR [ebp-24], eax
        mov eax, 8
        mov DWORD PTR [ebp-44], eax
L392:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, DWORD PTR [ebp-44]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L394
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, DWORD PTR [ebp-16]
        push eax
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 4
        pop ebx
        imul eax, ebx
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        pop ebx
        xor eax, ebx
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L395
        mov eax, DWORD PTR [ebp-32]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-32], eax
L395:
L393:
        mov eax, DWORD PTR [ebp-24]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-24], eax
        jmp L392
L394:
        mov eax, OFFSET s_97
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-32]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_98
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-20]
        mov eax, DWORD PTR [eax]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_99
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-20]
        push eax
        mov eax, 28
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_22
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_100
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_101
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_102
        jmp L398
L397:
        mov eax, OFFSET s_103
L398:
        push eax
        call f_say
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_104
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-4]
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
        mov eax, OFFSET s_102
        jmp L400
L399:
        mov eax, OFFSET s_103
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
        mov DWORD PTR [ebp-36], eax
        mov eax, DWORD PTR [ebp-28]
        push eax
        mov eax, 1
        push eax
        mov eax, DWORD PTR [ebp-36]
        push eax
        call f_vt_put
        add esp, 12
        mov eax, OFFSET s_105
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-28]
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
        mov eax, OFFSET s_102
        jmp L402
L401:
        mov eax, OFFSET s_103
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
        mov eax, OFFSET s_106
        push eax
        call f_puts
        add esp, 4
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_107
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
L403:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L405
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
        mov eax, OFFSET s_40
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
L404:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov eax, OFFSET s_108
        push eax
        call f_say
        add esp, 4
        mov eax, 0
        mov DWORD PTR [ebp-4], eax
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        mov DWORD PTR [ebp-12], eax
L406:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, DWORD PTR [ebp-12]
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
        test eax, eax
        jz L408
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
        jz L411
        mov eax, DWORD PTR [ebp-8]
        mov eax, DWORD PTR [eax]
        push eax
        mov eax, OFFSET s_109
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
        mov eax, OFFSET s_40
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
        mov eax, OFFSET s_110
        push eax
        call f_run
        add esp, 8
L409:
L407:
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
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
        mov DWORD PTR [ebp-4], eax
L412:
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
        jz L414
        jmp L412
L414:
        mov eax, DWORD PTR [ebp-8]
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
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 8
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jnz L420
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 127
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
L420:
        test eax, eax
        jz L418
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setg al
        movzx eax, al
        test eax, eax
        jz L421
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
L421:
        jmp L412
L418:
        mov eax, DWORD PTR [ebp-8]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setge al
        movzx eax, al
        test eax, eax
        jz L425
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 78
        pop ebx
        cmp ebx, eax
        setl al
        movzx eax, al
L425:
        test eax, eax
        jz L423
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
L423:
        jmp L412
L413:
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
L426:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L428
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L428:
        test eax, eax
        jz L427
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L426
L427:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L429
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
L431:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L432
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L431
L432:
L429:
        mov eax, OFFSET b_LINE
        movzx eax, BYTE PTR [eax]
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_111
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L435
        mov eax, OFFSET s_112
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_113
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_114
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_115
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_116
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_117
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_118
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_119
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_120
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_121
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_122
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_123
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_124
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L435:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_125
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_126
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_127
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_128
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_129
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_130
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L447
        mov eax, DWORD PTR [ebp-4]
        push eax
        call f_drop
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L447:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_131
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_132
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L451
        call f_tm_check
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_107
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L451:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_133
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_134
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
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_135
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jnz L459
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_136
        push eax
        call f_same
        add esp, 8
L459:
        test eax, eax
        jz L457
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
        jz L460
        mov eax, OFFSET s_73
        push eax
        call f_say
        add esp, 4
        jmp L461
L460:
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_136
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L462
        mov eax, OFFSET s_137
        push eax
        call f_puts
        add esp, 4
        mov eax, DWORD PTR [ebp-12]
        mov eax, DWORD PTR [eax]
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_138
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
        mov eax, OFFSET s_139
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
        jmp L463
L462:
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
        jz L464
        mov eax, OFFSET s_140
        push eax
        call f_say
        add esp, 4
        jmp L465
L464:
        mov eax, DWORD PTR [ebp-12]
        push eax
        mov eax, 12
        pop ebx
        add eax, ebx
        mov eax, DWORD PTR [eax]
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
        mov eax, OFFSET b_LINE
        mov DWORD PTR [ebp-8], eax
        mov eax, OFFSET b_LINE
        push eax
        mov eax, OFFSET s_141
        push eax
        call f_same
        add esp, 8
        test eax, eax
        jz L466
        mov eax, DWORD PTR [ebp-4]
        mov DWORD PTR [ebp-8], eax
L468:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 0
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
        test eax, eax
        jz L470
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        setne al
        movzx eax, al
L470:
        test eax, eax
        jz L469
        mov eax, DWORD PTR [ebp-4]
        push eax
        mov eax, 1
        pop ebx
        add eax, ebx
        mov DWORD PTR [ebp-4], eax
        jmp L468
L469:
        mov eax, DWORD PTR [ebp-4]
        movzx eax, BYTE PTR [eax]
        push eax
        mov eax, 32
        pop ebx
        cmp ebx, eax
        sete al
        movzx eax, al
        test eax, eax
        jz L471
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
L471:
L466:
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
        jz L473
        mov eax, OFFSET s_142
        push eax
        call f_say
        add esp, 4
        mov eax, 1
        mov esp, ebp
        pop ebp
        ret
L473:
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
        mov eax, OFFSET s_143
        push eax
        mov eax, OFFSET s_144
        push eax
        mov eax, OFFSET s_145
        push eax
        mov eax, OFFSET s_146
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_147
        push eax
        mov eax, OFFSET s_144
        push eax
        mov eax, OFFSET s_148
        push eax
        mov eax, OFFSET s_149
        push eax
        mov eax, 0
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_150
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_152
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hello
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_153
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_154
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_primes
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_155
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_156
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_fib
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_157
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_158
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_total
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_159
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_160
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_hanoi
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_161
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_162
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_sort
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_163
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_164
        push eax
        mov eax, 0
        push eax
        mov eax, OFFSET f_bits
        push eax
        call f_put
        add esp, 20
        mov eax, OFFSET s_109
        push eax
        mov eax, OFFSET s_151
        push eax
        mov eax, OFFSET s_165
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
        mov eax, 0x40000
        push eax
        call f_tm_start
        add esp, 8
        mov eax, OFFSET s_166
        push eax
        call f_puts
        add esp, 4
        mov eax, OFFSET s_0
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_167
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_COUNT
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_168
        push eax
        call f_say
        add esp, 4
        mov eax, OFFSET s_169
        push eax
        call f_puts
        add esp, 4
        mov ebx, OFFSET g_TM_BYTES
        mov eax, DWORD PTR [ebx]
        push eax
        call f_putn
        add esp, 4
        mov eax, OFFSET s_170
        push eax
        call f_say
        add esp, 4
        call f_selftest
L475:
        mov eax, OFFSET s_171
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
        mov eax, OFFSET s_172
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
        .ascii "constant"
        .byte 0
s_25:
        .ascii "input"
        .byte 0
s_26:
        .ascii "and"
        .byte 0
s_27:
        .ascii "or"
        .byte 0
s_28:
        .ascii "xor"
        .byte 0
s_29:
        .ascii "not"
        .byte 0
s_30:
        .ascii "add"
        .byte 0
s_31:
        .ascii "sub"
        .byte 0
s_32:
        .ascii "less"
        .byte 0
s_33:
        .ascii "choose"
        .byte 0
s_34:
        .ascii "latch"
        .byte 0
s_35:
        .ascii "row and"
        .byte 0
s_36:
        .ascii "row or"
        .byte 0
s_37:
        .ascii "row xor"
        .byte 0
s_38:
        .ascii "row not"
        .byte 0
s_39:
        .ascii "?"
        .byte 0
s_40:
        .ascii "  "
        .byte 0
s_41:
        .ascii " of "
        .byte 0
s_42:
        .ascii " and "
        .byte 0
s_43:
        .ascii " = "
        .byte 0
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."
        .byte 0
s_45:
        .ascii "Hello from an object of NinuxOS on "
        .byte 0
s_46:
        .ascii "Primes below 100:"
        .byte 0
s_47:
        .ascii "Fibonacci:"
        .byte 0
s_48:
        .ascii "1 + 2 + ... + 100 = "
        .byte 0
s_49:
        .ascii "Ten discs of Hanoi moved in "
        .byte 0
s_50:
        .ascii " moves."
        .byte 0
s_51:
        .ascii "functional objects"
        .byte 0
s_52:
        .ascii "Its letters in order: ["
        .byte 0
s_53:
        .ascii "]"
        .byte 0
s_54:
        .ascii "A word of this machine: "
        .byte 0
s_55:
        .ascii " bits. 7 * -6 = "
        .byte 0
s_56:
        .ascii ", 1 << 12 = "
        .byte 0
s_57:
        .ascii ", 30000 >> 3 = "
        .byte 0
s_58:
        .ascii ", 30000 // 7 = "
        .byte 0
s_59:
        .ascii ", 30000 % 7 = "
        .byte 0
s_60:
        .ascii ", 12 ^ 7 = "
        .byte 0
s_61:
        .ascii ", ~12 = "
        .byte 0
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."
        .byte 0
s_63:
        .ascii "Trainman has no bank to give now."
        .byte 0
s_64:
        .ascii "An object that comes now is to lie at "
        .byte 0
s_65:
        .ascii "; "
        .byte 0
s_66:
        .ascii " bytes are free."
        .byte 0
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."
        .byte 0
s_68:
        .ascii "That was too short to be an object."
        .byte 0
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."
        .byte 0
s_70:
        .ascii "Taken into the cabinet: "
        .byte 0
s_71:
        .ascii ", "
        .byte 0
s_72:
        .ascii " bytes."
        .byte 0
s_73:
        .ascii "No such object in the cabinet."
        .byte 0
s_74:
        .ascii "That object is part of the seed itself: it does not leave."
        .byte 0
s_75:
        .ascii "Gone from the cabinet; its bank is nobody"
        .byte 39
        .ascii "s again."
        .byte 0
s_76:
        .ascii "Trainman has no memory to give on this machine."
        .byte 0
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."
        .byte 0
s_78:
        .ascii "An address inside the second is owner "
        .byte 0
s_79:
        .byte 39
        .ascii "s. The third is handed over: now owner "
        .byte 0
s_80:
        .byte 39
        .ascii "s."
        .byte 0
s_81:
        .ascii "Owner 7 asks for all there is: "
        .byte 0
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."
        .byte 0
s_83:
        .ascii "GIVEN - that is wrong."
        .byte 0
s_84:
        .ascii "The call of owner 7 ends: "
        .byte 0
s_85:
        .ascii " bank comes back."
        .byte 0
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"
        .byte 0
s_87:
        .ascii " faults found."
        .byte 0
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "
        .byte 0
s_89:
        .ascii " faults. The row now:"
        .byte 0
s_90:
        .ascii "Vatman has no memory to drive in on this machine."
        .byte 0
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"
        .byte 0
s_92:
        .ascii "1 + 1 + 1: sum "
        .byte 0
s_93:
        .ascii ", carry "
        .byte 0
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "
        .byte 0
s_95:
        .ascii ", carries "
        .byte 0
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "
        .byte 0
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "
        .byte 0
s_98:
        .ascii " of 8 words right; the first is "
        .byte 0
s_99:
        .ascii ", the last "
        .byte 0
s_100:
        .ascii "Three circuits that must not run:"
        .byte 0
s_101:
        .ascii "  a link that points past the row: "
        .byte 0
s_102:
        .ascii "refused."
        .byte 0
s_103:
        .ascii "DRIVEN - that is wrong."
        .byte 0
s_104:
        .ascii "  a loop that goes through no latch: "
        .byte 0
s_105:
        .ascii "  a row that is another owner"
        .byte 39
        .ascii "s bank: "
        .byte 0
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "
        .byte 0
s_107:
        .ascii " faults in the row of banks."
        .byte 0
s_108:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_109:
        .ascii "echo"
        .byte 0
s_110:
        .byte 0
s_111:
        .ascii "help"
        .byte 0
s_112:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_114:
        .ascii "meta NAME       its META"
        .byte 0
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_116:
        .ascii "selftest        every program called"
        .byte 0
s_117:
        .ascii "room            where an object that comes later is to lie"
        .byte 0
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"
        .byte 0
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"
        .byte 0
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"
        .byte 0
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"
        .byte 0
s_122:
        .ascii "trainman        the conductor tried"
        .byte 0
s_123:
        .ascii "vatman          the driver of circuits in memory tried"
        .byte 0
s_124:
        .ascii "off             the machine stops"
        .byte 0
s_125:
        .ascii "list"
        .byte 0
s_126:
        .ascii "selftest"
        .byte 0
s_127:
        .ascii "off"
        .byte 0
s_128:
        .ascii "room"
        .byte 0
s_129:
        .ascii "load"
        .byte 0
s_130:
        .ascii "drop"
        .byte 0
s_131:
        .ascii "banks"
        .byte 0
s_132:
        .ascii "check"
        .byte 0
s_133:
        .ascii "trainman"
        .byte 0
s_134:
        .ascii "vatman"
        .byte 0
s_135:
        .ascii "show"
        .byte 0
s_136:
        .ascii "meta"
        .byte 0
s_137:
        .ascii "name:"
        .byte 0
s_138:
        .ascii "  type:"
        .byte 0
s_139:
        .ascii "  what:"
        .byte 0
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_141:
        .ascii "run"
        .byte 0
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_143:
        .ascii "readme"
        .byte 0
s_144:
        .ascii "text"
        .byte 0
s_145:
        .ascii "what this is"
        .byte 0
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_147:
        .ascii "rules"
        .byte 0
s_148:
        .ascii "the rules of the system"
        .byte 0
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_150:
        .ascii "hello"
        .byte 0
s_151:
        .ascii "app"
        .byte 0
s_152:
        .ascii "a greeting"
        .byte 0
s_153:
        .ascii "primes"
        .byte 0
s_154:
        .ascii "the primes below 100"
        .byte 0
s_155:
        .ascii "fib"
        .byte 0
s_156:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_157:
        .ascii "total"
        .byte 0
s_158:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_159:
        .ascii "hanoi"
        .byte 0
s_160:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_161:
        .ascii "sort"
        .byte 0
s_162:
        .ascii "the letters of a text put in order"
        .byte 0
s_163:
        .ascii "bits"
        .byte 0
s_164:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_165:
        .ascii "what was typed, said back"
        .byte 0
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_167:
        .ascii "Cabinet: "
        .byte 0
s_168:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_169:
        .ascii "Trainman holds "
        .byte 0
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."
        .byte 0
s_171:
        .ascii "ninux> "
        .byte 0
s_172:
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
g_VT_REFUSED: .skip 4
g_COUNT: .skip 4
g_MOVES: .skip 4
g_OWNER: .skip 4
boot_stack: .skip 65536
boot_stack_top:
bss_end:
