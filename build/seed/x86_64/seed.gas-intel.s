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
        mov rax, 2
        movabs rbx, OFFSET g_OWNER
        mov QWORD PTR [rbx], rax
        call f_main
        jmp halted
f_tm_puts:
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
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_putn:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L3
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        push rax
        call f_tm_putn
        add rsp, 8
L3:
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
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_nl:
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
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_head:
        push rbp
        mov rbp, rsp
        mov rax, 48
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_seal:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        xor rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        xor rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        xor rax, rbx
        push rax
        mov rax, 0x5B4E
        pop rbx
        xor rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_write:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 0x5B4E
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+32]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+24]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 0x5D4E
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+48]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_fill:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+24]
        mov QWORD PTR [rbp-16], rax
L5:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L7
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov BYTE PTR [rbx], al
L6:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L5
L7:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_start:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 15
        pop rbx
        add rax, rbx
        push rax
        mov rax, -16
        pop rbx
        and rax, rbx
        movabs rbx, OFFSET g_TM_FROM
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, -16
        pop rbx
        and rax, rbx
        movabs rbx, OFFSET g_TM_BYTES
        mov QWORD PTR [rbx], rax
        mov rax, 0
        movabs rbx, OFFSET g_TM_FAULTS
        mov QWORD PTR [rbx], rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0x100
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L8
        mov rax, 0
        movabs rbx, OFFSET g_TM_BYTES
        mov QWORD PTR [rbx], rax
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L8:
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 229
        push rax
        call f_tm_fill
        add rsp, 24
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_tm_write
        add rsp, 40
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_inside:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_head
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_holds:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_head
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_sound:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0x5B4E
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jnz L12
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L12:
        test rax, rax
        jz L10
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L10:
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_head
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L15
        mov rax, QWORD PTR [rbp-8]
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        pop rbx
        sub rbx, rax
        mov rax, rbx
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
L15:
        test rax, rax
        jz L13
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L13:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L16
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0x5D4E
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L16:
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_next:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_sound
        add rsp, 8
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L19
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L19:
        test rax, rax
        jz L17
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L17:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+16], rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L20
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L20:
        mov rax, QWORD PTR [rbp+16]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_find:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L22
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L22:
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-8], rax
L24:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L25
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L28
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L28:
        test rax, rax
        jz L26
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
L26:
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        jmp L24
L25:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_free:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-16], rax
L29:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L31
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L31:
        test rax, rax
        jz L30
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 16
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
        jz L32
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_holds
        add rsp, 8
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L32:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        jmp L29
L30:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_largest:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-16], rax
L34:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L36
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L36:
        test rax, rax
        jz L35
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 16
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
        jz L39
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L40
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_holds
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_holds
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
L40:
L39:
        test rax, rax
        jz L37
        mov rax, QWORD PTR [rbp-16]
        mov QWORD PTR [rbp-8], rax
L37:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        jmp L34
L35:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_may:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        call f_tm_free
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L41
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
L41:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0x1000
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L43
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L43:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 4
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        push rax
        mov rax, 3
        pop rbx
        imul rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_give:
        push rbp
        mov rbp, rsp
        sub rsp, 64
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L47
        mov rax, QWORD PTR [rbp+40]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L47
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L47
        mov rax, QWORD PTR [rbp+40]
        push rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        call f_tm_may
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
L47:
        test rax, rax
        jz L45
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L45:
        call f_tm_head
        push rax
        mov rax, QWORD PTR [rbp+40]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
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
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-16], rax
L48:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L49
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 16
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
        jz L52
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L52
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L53
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L53:
L52:
        test rax, rax
        jz L50
        jmp L49
L50:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        jmp L48
L49:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L54
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L54:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        call f_tm_head
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L56
        mov rax, QWORD PTR [rbp-24]
        mov QWORD PTR [rbp-8], rax
L56:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_inside
        add rsp, 8
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_head
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-40], rax
        mov rax, 0
        mov QWORD PTR [rbp-48], rax
        mov rax, 0
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-40]
        mov QWORD PTR [rbp-64], rax
L58:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L60
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 229
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L61
        mov rax, 1
        mov QWORD PTR [rbp-48], rax
L61:
L59:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-56], rax
        jmp L58
L60:
        mov rax, QWORD PTR [rbp-48]
        test rax, rax
        jz L63
        movabs rbx, OFFSET g_TM_FAULTS
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movabs rbx, OFFSET g_TM_FAULTS
        mov QWORD PTR [rbx], rax
        movabs rax, OFFSET s_1
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
L63:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L65
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_tm_write
        add rsp, 40
L65:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_tm_write
        add rsp, 40
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_head
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 0
        push rax
        call f_tm_fill
        add rsp, 24
        mov rax, QWORD PTR [rbp-32]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_take:
        push rbp
        mov rbp, rsp
        sub rsp, 40
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L69
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jnz L69
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L69:
        test rax, rax
        jz L67
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L67:
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L72
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 16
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
        jz L72
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_tm_sound
        add rsp, 8
L72:
        test rax, rax
        jz L70
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
L70:
        mov rax, QWORD PTR [rbp-8]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L75
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0x5D4E
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L75:
        test rax, rax
        jz L73
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L78
        mov rax, QWORD PTR [rbp-40]
        push rax
        call f_tm_sound
        add rsp, 8
        test rax, rax
        jz L78
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L78:
        test rax, rax
        jz L76
        mov rax, QWORD PTR [rbp-40]
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
L76:
L73:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 229
        push rax
        call f_tm_fill
        add rsp, 24
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_tm_write
        add rsp, 40
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_hand:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp+24]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jnz L81
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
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
        jnz L81
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L81:
        test rax, rax
        jz L79
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L79:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_lock:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L84
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jnz L84
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L84:
        test rax, rax
        jz L82
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L82:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, 3
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_whose:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L85
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L85:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_off:
        push rbp
        mov rbp, rsp
        sub rsp, 24
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, 1
        mov QWORD PTR [rbp-16], rax
L87:
        mov rax, QWORD PTR [rbp-16]
        test rax, rax
        jz L89
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L89:
        test rax, rax
        jz L88
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L90:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L91
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+24]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L94
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L95
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L95:
L94:
        test rax, rax
        jz L92
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        call f_tm_take
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        mov rax, 1
        mov QWORD PTR [rbp-16], rax
        jmp L91
L92:
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-24], rax
        jmp L90
L91:
        jmp L87
L88:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_leave:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L96
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L96:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 0
        push rax
        call f_tm_off
        add rsp, 16
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_end_call:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L98
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L98:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        push rax
        call f_tm_off
        add rsp, 16
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_list:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L100
        movabs rax, OFFSET s_2
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L100:
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-8], rax
L102:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L103
        movabs rax, OFFSET s_3
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        call f_tm_putn
        add rsp, 8
        movabs rax, OFFSET s_4
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_putn
        add rsp, 8
        movabs rax, OFFSET s_5
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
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
        jz L104
        movabs rax, OFFSET s_6
        push rax
        call f_tm_puts
        add rsp, 8
        jmp L105
L104:
        movabs rax, OFFSET s_7
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_putn
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L106
        movabs rax, OFFSET s_8
        jmp L107
L106:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L108
        movabs rax, OFFSET s_9
        jmp L109
L108:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 3
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L110
        movabs rax, OFFSET s_10
        jmp L111
L110:
        movabs rax, OFFSET s_11
L111:
L109:
L107:
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L112
        movabs rax, OFFSET s_12
        jmp L113
L112:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L114
        movabs rax, OFFSET s_13
        jmp L115
L114:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 3
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L116
        movabs rax, OFFSET s_14
        jmp L117
L116:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 4
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L118
        movabs rax, OFFSET s_15
        jmp L119
L118:
        movabs rax, OFFSET s_16
L119:
L117:
L115:
L113:
        push rax
        call f_tm_puts
        add rsp, 8
L105:
        call f_tm_nl
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        jmp L102
L103:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_tm_check:
        push rbp
        mov rbp, rsp
        sub rsp, 64
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L120:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L122
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L122:
        test rax, rax
        jz L121
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_sound
        add rsp, 8
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L123
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        movabs rax, OFFSET s_17
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        call f_tm_putn
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0x5B4E
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jnz L127
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_seal
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L127:
        test rax, rax
        jz L125
        movabs rax, OFFSET s_18
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
L125:
        movabs rax, OFFSET s_19
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_putn
        add rsp, 8
        movabs rax, OFFSET s_20
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
        jmp L124
L123:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 16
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
        jz L128
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_inside
        add rsp, 8
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_holds
        add rsp, 8
        mov QWORD PTR [rbp-48], rax
        mov rax, 0
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-48]
        mov QWORD PTR [rbp-64], rax
L130:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L132
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 229
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L133
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        movabs rax, OFFSET s_21
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        add rax, rbx
        push rax
        movabs rbx, OFFSET g_TM_FROM
        mov rax, QWORD PTR [rbx]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        push rax
        call f_tm_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
        jmp L132
L133:
L131:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-56], rax
        jmp L130
L132:
L128:
L124:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_next
        add rsp, 8
        mov QWORD PTR [rbp-24], rax
        jmp L120
L121:
        mov rax, QWORD PTR [rbp-16]
        push rax
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L135
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        movabs rax, OFFSET s_23
        push rax
        call f_tm_puts
        add rsp, 8
        call f_tm_nl
L135:
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_puts:
        push rbp
        mov rbp, rsp
L137:
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L138
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+16], rax
        jmp L137
L138:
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
        jz L139
        mov rax, 45
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        neg rax
        mov QWORD PTR [rbp+16], rax
L139:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L141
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
L141:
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
L143:
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L145
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L145:
        test rax, rax
        jz L144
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
        jmp L143
L144:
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
L146:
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
        jz L147
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L146
L147:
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
L148:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L150
        mov rax, 32
        call rt_putc
L149:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L148
L150:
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
        jz L151
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L151:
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
L153:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L155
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
        jz L156
        mov rax, QWORD PTR [rbp-16]
        mov rsp, rbp
        pop rbp
        ret
L156:
L154:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L153
L155:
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
        jz L158
        mov rax, QWORD PTR [rbp+24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_24
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L158:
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
        movabs rax, OFFSET s_25
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_0
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_22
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
        movabs rax, OFFSET s_26
        push rax
        call f_puts
        add rsp, 8
        mov rax, 2
        mov QWORD PTR [rbp-8], rax
        mov rax, 100
        mov QWORD PTR [rbp-32], rax
L160:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L162
        mov rax, 2
        mov QWORD PTR [rbp-16], rax
        mov rax, 1
        mov QWORD PTR [rbp-24], rax
L163:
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
        jz L164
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
        jz L165
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        jmp L164
L165:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L163
L164:
        mov rax, QWORD PTR [rbp-24]
        test rax, rax
        jz L167
        mov rax, 32
        call rt_putc
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_putn
        add rsp, 8
L167:
L161:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L160
L162:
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
        movabs rax, OFFSET s_27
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
L169:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L171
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
L170:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L169
L171:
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
L172:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L174
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L173:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L172
L174:
        movabs rax, OFFSET s_28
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
        jz L175
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L175:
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
        movabs rax, OFFSET s_29
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_30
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
        jz L177
        movabs rax, OFFSET s_31
        mov QWORD PTR [rbp+16], rax
L177:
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
        jz L179
        mov rax, 31
        mov QWORD PTR [rbp-8], rax
L179:
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-40], rax
L181:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L183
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
L182:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L181
L183:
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
L184:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-48]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L186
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
L187:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L189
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
        jz L190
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
L190:
L188:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L187
L189:
L185:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L184
L186:
        movabs rax, OFFSET s_32
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET b_WORK
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_33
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
        movabs rax, OFFSET s_34
        push rax
        call f_puts
        add rsp, 8
        mov rax, 64
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_35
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
        movabs rax, OFFSET s_36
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
        movabs rax, OFFSET s_37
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
        movabs rax, OFFSET s_38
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
        movabs rax, OFFSET s_39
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
        movabs rax, OFFSET s_40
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
        movabs rax, OFFSET s_41
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        not rax
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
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
f_room:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L192
        movabs rax, OFFSET s_42
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L192:
        call f_tm_largest
        mov QWORD PTR [rbp-8], rax
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L194
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_holds
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        movabs rbx, OFFSET g_OWNER
        mov rax, QWORD PTR [rbx]
        push rax
        call f_tm_may
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L196
        movabs rbx, OFFSET g_OWNER
        mov rax, QWORD PTR [rbx]
        push rax
        call f_tm_may
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
L196:
L194:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 64
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L198
        movabs rax, OFFSET s_43
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L198:
        movabs rax, OFFSET s_44
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_45
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_46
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
L200:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L201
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
        jz L202
        jmp L200
L202:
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
        jz L206
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 57
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L206:
        test rax, rax
        jz L204
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 48
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L205
L204:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 97
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L209
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 102
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L209:
        test rax, rax
        jz L207
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 87
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L208
L207:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 65
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L212
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 70
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L212:
        test rax, rax
        jz L210
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 55
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L211
L210:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 46
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L213
        mov rax, -1
        mov rsp, rbp
        pop rbp
        ret
L213:
L211:
L208:
L205:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L215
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
L215:
        jmp L200
L201:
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
        sub rsp, 72
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L217
        call f_room
        mov rsp, rbp
        pop rbp
        ret
L217:
        mov rax, 72
        mov QWORD PTR [rbp-8], rax
        movabs rax, OFFSET s_47
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
L219:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L220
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
        jz L221
        movabs rax, OFFSET s_48
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L221:
        movabs rax, OFFSET b_HEADBUF
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L219
L220:
        movabs rax, OFFSET b_HEADBUF
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-24], rax
        movabs rax, OFFSET b_HEADBUF
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-32], rax
        movabs rax, OFFSET b_HEADBUF
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 79
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L223
        movabs rax, OFFSET b_HEADBUF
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
        jz L223
        movabs rax, OFFSET b_HEADBUF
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
        jz L223
        movabs rax, OFFSET b_HEADBUF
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
L223:
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        test rax, rax
        jz L224
        movabs rax, OFFSET b_HEADBUF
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
        test rax, rax
        jz L224
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L224
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L224
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 16
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L224:
        mov QWORD PTR [rbp-40], rax
        mov rax, 0
        mov QWORD PTR [rbp-48], rax
        mov rax, QWORD PTR [rbp-40]
        test rax, rax
        jz L225
        movabs rbx, OFFSET g_OWNER
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        push rax
        mov rax, 4
        push rax
        movabs rax, OFFSET b_HEADBUF
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_give
        add rsp, 40
        mov QWORD PTR [rbp-48], rax
L225:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L227
        mov rax, 0
        mov QWORD PTR [rbp-64], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-72], rax
L229:
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L231
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        add rax, rbx
        push rax
        movabs rax, OFFSET b_HEADBUF
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        add rax, rbx
        movzx rax, BYTE PTR [rax]
        pop rbx
        mov BYTE PTR [rbx], al
L230:
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-64], rax
        jmp L229
L231:
L227:
L232:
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
        jz L234
        jmp L233
L234:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L238
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L238:
        test rax, rax
        jz L236
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        mov BYTE PTR [rbx], al
L236:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L232
L233:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L241
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L241:
        test rax, rax
        jz L239
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L242
        mov rax, QWORD PTR [rbp-48]
        push rax
        call f_tm_take
        add rsp, 8
L242:
        movabs rax, OFFSET s_49
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L239:
        mov rax, QWORD PTR [rbp-48]
        push rax
        call f_tm_lock
        add rsp, 8
        mov rax, QWORD PTR [rbp-48]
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
        mov rax, QWORD PTR [rbp-48]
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
        mov rax, QWORD PTR [rbp-48]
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
        mov rax, QWORD PTR [rbp-48]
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
        mov rax, QWORD PTR [rbp-48]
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
        movabs rbx, OFFSET g_OWNER
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movabs rbx, OFFSET g_OWNER
        mov QWORD PTR [rbx], rax
        movabs rax, OFFSET s_50
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-48]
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
        movabs rax, OFFSET s_51
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_52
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
f_drop:
        push rbp
        mov rbp, rsp
        sub rsp, 40
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_find
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L244
        movabs rax, OFFSET s_53
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L244:
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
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
        jz L246
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_whose
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
L246:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L248
        movabs rax, OFFSET s_54
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L248:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_leave
        add rsp, 8
        movabs rax, OFFSET b_CAB
        push rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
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
        mov QWORD PTR [rbp-24], rax
L250:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L251
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, 5
        mov QWORD PTR [rbp-40], rax
L252:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L254
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 5
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        mov QWORD PTR [rbx], rax
L253:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L252
L254:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L250
L251:
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        movabs rbx, OFFSET g_COUNT
        mov QWORD PTR [rbx], rax
        movabs rax, OFFSET s_55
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
f_trial:
        push rbp
        mov rbp, rsp
        sub rsp, 48
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L255
        movabs rax, OFFSET s_56
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L255:
        mov rax, 7
        push rax
        mov rax, 100
        push rax
        mov rax, 2
        push rax
        mov rax, 1
        push rax
        mov rax, 0
        push rax
        call f_tm_give
        add rsp, 40
        mov QWORD PTR [rbp-8], rax
        mov rax, 7
        push rax
        mov rax, 0x3E8
        push rax
        mov rax, 2
        push rax
        mov rax, 2
        push rax
        mov rax, 0
        push rax
        call f_tm_give
        add rsp, 40
        mov QWORD PTR [rbp-16], rax
        mov rax, 8
        push rax
        mov rax, 64
        push rax
        mov rax, 2
        push rax
        mov rax, 3
        push rax
        mov rax, 0
        push rax
        call f_tm_give
        add rsp, 40
        mov QWORD PTR [rbp-24], rax
        movabs rax, OFFSET s_57
        push rax
        call f_say
        add rsp, 8
        call f_tm_list
        movabs rax, OFFSET s_58
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 10
        pop rbx
        add rax, rbx
        push rax
        call f_tm_whose
        add rsp, 8
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_59
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 9
        push rax
        call f_tm_hand
        add rsp, 16
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_tm_whose
        add rsp, 8
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_60
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_61
        push rax
        call f_puts
        add rsp, 8
        mov rax, 7
        push rax
        call f_tm_free
        push rax
        mov rax, 2
        push rax
        mov rax, 3
        push rax
        mov rax, 0
        push rax
        call f_tm_give
        add rsp, 40
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L257
        movabs rax, OFFSET s_62
        push rax
        call f_say
        add rsp, 8
        jmp L258
L257:
        movabs rax, OFFSET s_63
        push rax
        call f_say
        add rsp, 8
L258:
        movabs rax, OFFSET s_64
        push rax
        call f_puts
        add rsp, 8
        mov rax, 7
        push rax
        call f_tm_end_call
        add rsp, 8
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_65
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_66
        push rax
        call f_say
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-40], rax
        call f_tm_largest
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-48], rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 0
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        mov BYTE PTR [rbx], al
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_67
        push rax
        call f_say
        add rsp, 8
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 0x5D4E
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 229
        pop rbx
        mov BYTE PTR [rbx], al
        mov rax, 7
        push rax
        call f_tm_leave
        add rsp, 8
        mov rax, 9
        push rax
        call f_tm_leave
        add rsp, 8
        movabs rax, OFFSET s_68
        push rax
        call f_puts
        add rsp, 8
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_69
        push rax
        call f_say
        add rsp, 8
        call f_tm_list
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
L259:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L261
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
        movabs rax, OFFSET s_70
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
L260:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L259
L261:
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
        movabs rax, OFFSET s_71
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L262:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L264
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
        jz L267
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        movabs rax, OFFSET s_72
        push rax
        call f_same
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L267:
        test rax, rax
        jz L265
        movabs rax, OFFSET s_70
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
        movabs rax, OFFSET s_73
        push rax
        call f_run
        add rsp, 16
L265:
L263:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L262
L264:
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
L268:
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
        jz L270
        jmp L268
L270:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 13
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L272
        jmp L269
L272:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L276
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 127
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L276:
        test rax, rax
        jz L274
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L277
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
L277:
        jmp L268
L274:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L281
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 78
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L281:
        test rax, rax
        jz L279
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
L279:
        jmp L268
L269:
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
L282:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L284
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L284:
        test rax, rax
        jz L283
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L282
L283:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L285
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
L287:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L288
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L287
L288:
L285:
        movabs rax, OFFSET b_LINE
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L289
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L289:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_74
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L291
        movabs rax, OFFSET s_75
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_76
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_77
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_78
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_79
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_80
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_81
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_82
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_83
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_84
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_85
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_86
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L291:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_87
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L293
        call f_listing
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L293:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_88
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L295
        call f_selftest
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L295:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_89
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L297
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L297:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_90
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L299
        call f_room
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L299:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_91
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L301
        call f_load
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L301:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_92
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L303
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_drop
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L303:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_93
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L305
        call f_tm_list
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L305:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_94
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L307
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_95
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L307:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_96
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L309
        call f_trial
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L309:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_97
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jnz L313
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_98
        push rax
        call f_same
        add rsp, 16
L313:
        test rax, rax
        jz L311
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
        jz L314
        movabs rax, OFFSET s_53
        push rax
        call f_say
        add rsp, 8
        jmp L315
L314:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_98
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L316
        movabs rax, OFFSET s_99
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_100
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
        movabs rax, OFFSET s_101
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
        jmp L317
L316:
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
        jz L318
        movabs rax, OFFSET s_102
        push rax
        call f_say
        add rsp, 8
        jmp L319
L318:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_say
        add rsp, 8
L319:
L317:
L315:
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L311:
        movabs rax, OFFSET b_LINE
        mov QWORD PTR [rbp-16], rax
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_103
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L320
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-16], rax
L322:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L324
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L324:
        test rax, rax
        jz L323
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L322
L323:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L325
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
L325:
L320:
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
        jz L327
        movabs rax, OFFSET s_104
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L327:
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
        movabs rax, OFFSET s_105
        push rax
        movabs rax, OFFSET s_106
        push rax
        movabs rax, OFFSET s_107
        push rax
        movabs rax, OFFSET s_108
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_109
        push rax
        movabs rax, OFFSET s_106
        push rax
        movabs rax, OFFSET s_110
        push rax
        movabs rax, OFFSET s_111
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_112
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_114
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hello
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_115
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_116
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_primes
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_117
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_118
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_fib
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_119
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_120
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_total
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_121
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_122
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hanoi
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_123
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_124
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_sort
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_125
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_126
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_bits
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_72
        push rax
        movabs rax, OFFSET s_113
        push rax
        movabs rax, OFFSET s_127
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_echo
        push rax
        call f_put
        add rsp, 40
        call f_nl
        movabs rax, OFFSET b_SLOTS
        push rax
        mov rax, 0x40000
        push rax
        call f_tm_start
        add rsp, 16
        movabs rax, OFFSET s_128
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_0
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_129
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_130
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_131
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_132
        push rax
        call f_say
        add rsp, 8
        call f_selftest
L329:
        movabs rax, OFFSET s_133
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
        jz L331
        jmp L330
L331:
        jmp L329
L330:
        movabs rax, OFFSET s_134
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
        .ascii ": an object with no socket (show it, or read its meta)."
        .byte 0
s_25:
        .ascii "Hello from an object of NinuxOS on "
        .byte 0
s_26:
        .ascii "Primes below 100:"
        .byte 0
s_27:
        .ascii "Fibonacci:"
        .byte 0
s_28:
        .ascii "1 + 2 + ... + 100 = "
        .byte 0
s_29:
        .ascii "Ten discs of Hanoi moved in "
        .byte 0
s_30:
        .ascii " moves."
        .byte 0
s_31:
        .ascii "functional objects"
        .byte 0
s_32:
        .ascii "Its letters in order: ["
        .byte 0
s_33:
        .ascii "]"
        .byte 0
s_34:
        .ascii "A word of this machine: "
        .byte 0
s_35:
        .ascii " bits. 7 * -6 = "
        .byte 0
s_36:
        .ascii ", 1 << 12 = "
        .byte 0
s_37:
        .ascii ", 30000 >> 3 = "
        .byte 0
s_38:
        .ascii ", 30000 // 7 = "
        .byte 0
s_39:
        .ascii ", 30000 % 7 = "
        .byte 0
s_40:
        .ascii ", 12 ^ 7 = "
        .byte 0
s_41:
        .ascii ", ~12 = "
        .byte 0
s_42:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."
        .byte 0
s_43:
        .ascii "Trainman has no bank to give now."
        .byte 0
s_44:
        .ascii "An object that comes now is to lie at "
        .byte 0
s_45:
        .ascii "; "
        .byte 0
s_46:
        .ascii " bytes are free."
        .byte 0
s_47:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."
        .byte 0
s_48:
        .ascii "That was too short to be an object."
        .byte 0
s_49:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."
        .byte 0
s_50:
        .ascii "Taken into the cabinet: "
        .byte 0
s_51:
        .ascii ", "
        .byte 0
s_52:
        .ascii " bytes."
        .byte 0
s_53:
        .ascii "No such object in the cabinet."
        .byte 0
s_54:
        .ascii "That object is part of the seed itself: it does not leave."
        .byte 0
s_55:
        .ascii "Gone from the cabinet; its bank is nobody"
        .byte 39
        .ascii "s again."
        .byte 0
s_56:
        .ascii "Trainman has no memory to give on this machine."
        .byte 0
s_57:
        .ascii "Three banks given: two to owner 7, one to owner 8."
        .byte 0
s_58:
        .ascii "An address inside the second is owner "
        .byte 0
s_59:
        .byte 39
        .ascii "s. The third is handed over: now owner "
        .byte 0
s_60:
        .byte 39
        .ascii "s."
        .byte 0
s_61:
        .ascii "Owner 7 asks for all there is: "
        .byte 0
s_62:
        .ascii "refused - a passenger gets a share of what is left, not all."
        .byte 0
s_63:
        .ascii "GIVEN - that is wrong."
        .byte 0
s_64:
        .ascii "The call of owner 7 ends: "
        .byte 0
s_65:
        .ascii " bank comes back."
        .byte 0
s_66:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"
        .byte 0
s_67:
        .ascii " faults found."
        .byte 0
s_68:
        .ascii "Set right, and owners 7 and 9 leave: "
        .byte 0
s_69:
        .ascii " faults. The row now:"
        .byte 0
s_70:
        .ascii "  "
        .byte 0
s_71:
        .ascii "Self-test: every program of the cabinet is called."
        .byte 0
s_72:
        .ascii "echo"
        .byte 0
s_73:
        .byte 0
s_74:
        .ascii "help"
        .byte 0
s_75:
        .ascii "list            the objects of the cabinet"
        .byte 0
s_76:
        .ascii "show NAME       the DATA of an object, if it is a text"
        .byte 0
s_77:
        .ascii "meta NAME       its META"
        .byte 0
s_78:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"
        .byte 0
s_79:
        .ascii "selftest        every program called"
        .byte 0
s_80:
        .ascii "room            where an object that comes later is to lie"
        .byte 0
s_81:
        .ascii "load            an object taken from the serial line into the cabinet"
        .byte 0
s_82:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"
        .byte 0
s_83:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"
        .byte 0
s_84:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"
        .byte 0
s_85:
        .ascii "trainman        the conductor tried"
        .byte 0
s_86:
        .ascii "off             the machine stops"
        .byte 0
s_87:
        .ascii "list"
        .byte 0
s_88:
        .ascii "selftest"
        .byte 0
s_89:
        .ascii "off"
        .byte 0
s_90:
        .ascii "room"
        .byte 0
s_91:
        .ascii "load"
        .byte 0
s_92:
        .ascii "drop"
        .byte 0
s_93:
        .ascii "banks"
        .byte 0
s_94:
        .ascii "check"
        .byte 0
s_95:
        .ascii " faults in the row of banks."
        .byte 0
s_96:
        .ascii "trainman"
        .byte 0
s_97:
        .ascii "show"
        .byte 0
s_98:
        .ascii "meta"
        .byte 0
s_99:
        .ascii "name:"
        .byte 0
s_100:
        .ascii "  type:"
        .byte 0
s_101:
        .ascii "  what:"
        .byte 0
s_102:
        .ascii "That object has no text as DATA (it is a program: type its name)."
        .byte 0
s_103:
        .ascii "run"
        .byte 0
s_104:
        .ascii "Not a word of the shell and not an object of the cabinet ("
        .byte 39
        .ascii "help"
        .byte 39
        .ascii " lists the words)."
        .byte 0
s_105:
        .ascii "readme"
        .byte 0
s_106:
        .ascii "text"
        .byte 0
s_107:
        .ascii "what this is"
        .byte 0
s_108:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."
        .byte 0
s_109:
        .ascii "rules"
        .byte 0
s_110:
        .ascii "the rules of the system"
        .byte 0
s_111:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."
        .byte 0
s_112:
        .ascii "hello"
        .byte 0
s_113:
        .ascii "app"
        .byte 0
s_114:
        .ascii "a greeting"
        .byte 0
s_115:
        .ascii "primes"
        .byte 0
s_116:
        .ascii "the primes below 100"
        .byte 0
s_117:
        .ascii "fib"
        .byte 0
s_118:
        .ascii "23 numbers of Fibonacci"
        .byte 0
s_119:
        .ascii "total"
        .byte 0
s_120:
        .ascii "1 + 2 + ... + 100"
        .byte 0
s_121:
        .ascii "hanoi"
        .byte 0
s_122:
        .ascii "ten discs moved, the moves counted"
        .byte 0
s_123:
        .ascii "sort"
        .byte 0
s_124:
        .ascii "the letters of a text put in order"
        .byte 0
s_125:
        .ascii "bits"
        .byte 0
s_126:
        .ascii "the word of this machine and its arithmetic"
        .byte 0
s_127:
        .ascii "what was typed, said back"
        .byte 0
s_128:
        .ascii "NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on "
        .byte 0
s_129:
        .ascii "Cabinet: "
        .byte 0
s_130:
        .ascii " objects. Type "
        .byte 39
        .ascii "help"
        .byte 39
        .ascii "."
        .byte 0
s_131:
        .ascii "Trainman holds "
        .byte 0
s_132:
        .ascii " bytes of memory: every one of them lies in a bank."
        .byte 0
s_133:
        .ascii "ninux> "
        .byte 0
s_134:
        .ascii "The machine stops."
        .byte 0
load_end:

.bss
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top:
bss_end:
