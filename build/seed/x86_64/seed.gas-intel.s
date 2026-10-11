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
f_vt_at:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 3
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_new:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 3
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 2
        push rax
        mov rax, 3
        push rax
        mov rax, 0
        push rax
        call f_tm_give
        add rsp, 40
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L137
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L137:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0x7B56
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, 0
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_set:
        push rbp
        mov rbp, rsp
        sub rsp, 8
        mov rax, QWORD PTR [rbp+48]
        push rax
        mov rax, QWORD PTR [rbp+40]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp+32]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+24]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp+40]
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_put:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_vt_at
        add rsp, 16
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_get:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_vt_at
        add rsp, 16
        push rax
        mov rax, 24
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
f_vt_row:
        push rbp
        mov rbp, rsp
        sub rsp, 16
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_vt_get
        add rsp, 16
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L141
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_whose
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp+16]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L141:
        test rax, rax
        jz L139
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L139:
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L144
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_inside
        add rsp, 8
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L144:
        test rax, rax
        jz L142
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L142:
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_holds
        add rsp, 8
        push rax
        mov rax, 8
        pop rbx
        xchg rax, rbx
        cqo
        idiv rbx
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_check:
        push rbp
        mov rbp, rsp
        sub rsp, 80
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_whose
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_tm_find
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L147
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L147
        mov rax, QWORD PTR [rbp-16]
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
        jnz L147
        mov rax, QWORD PTR [rbp+16]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 0x7B56
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L147:
        test rax, rax
        jz L145
        mov rax, -1
        mov rsp, rbp
        pop rbp
        ret
L145:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L150
        mov rax, 3
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_holds
        add rsp, 8
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
L150:
        test rax, rax
        jz L148
        mov rax, -1
        mov rsp, rbp
        pop rbp
        ret
L148:
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-24]
        mov QWORD PTR [rbp-80], rax
L151:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-80]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L153
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-48], rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-64], rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L156
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 15
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
L156:
        test rax, rax
        jz L154
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
L154:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L157
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L161
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jnz L161
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jnz L161
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
L161:
        test rax, rax
        jz L159
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
L159:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L164
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jnz L165
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
L165:
L164:
        test rax, rax
        jz L162
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
L162:
L157:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 11
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L166
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_vt_row
        add rsp, 24
        mov QWORD PTR [rbp-72], rax
        mov rax, QWORD PTR [rbp-72]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L170
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_vt_row
        add rsp, 24
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L170:
        test rax, rax
        jz L168
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
L168:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 14
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L173
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_vt_row
        add rsp, 24
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L173:
        test rax, rax
        jz L171
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov rsp, rbp
        pop rbp
        ret
L171:
L166:
L152:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L151
L153:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_work:
        push rbp
        mov rbp, rsp
        sub rsp, 80
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L174
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L174:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L176
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L176:
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_vt_get
        add rsp, 16
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_vt_get
        add rsp, 16
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 11
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L178
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-48], rax
        mov rax, 0
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp+32]
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp+16]
        push rax
        call f_vt_row
        add rsp, 24
        mov QWORD PTR [rbp-80], rax
L180:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, QWORD PTR [rbp-80]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L182
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-64], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 14
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L183
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, -1
        pop rbx
        xor rax, rbx
        mov QWORD PTR [rbp-64], rax
        jmp L184
L183:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-72], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 11
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L185
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        and rax, rbx
        mov QWORD PTR [rbp-64], rax
        jmp L186
L185:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 12
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L187
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        or rax, rbx
        mov QWORD PTR [rbp-64], rax
        jmp L188
L187:
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        xor rax, rbx
        mov QWORD PTR [rbp-64], rax
L188:
L186:
L184:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        mov QWORD PTR [rbx], rax
L181:
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-56], rax
        jmp L180
L182:
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L178:
        mov rax, 0
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L189
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        and rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L190
L189:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 3
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L191
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        or rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L192
L191:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 4
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L193
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        xor rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L194
L193:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 5
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L195
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, -1
        pop rbx
        xor rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L196
L195:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 6
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L197
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L198
L197:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 7
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L199
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-40], rax
        jmp L200
L199:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L201
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L203
        mov rax, 1
        mov QWORD PTR [rbp-40], rax
L203:
        jmp L202
L201:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L205
        mov rax, QWORD PTR [rbp-32]
        mov QWORD PTR [rbp-40], rax
L205:
L202:
L200:
L198:
L196:
L194:
L192:
L190:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_run:
        push rbp
        mov rbp, rsp
        sub rsp, 72
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_vt_check
        add rsp, 8
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L207
        movabs rbx, OFFSET g_VT_REFUSED
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        movabs rbx, OFFSET g_VT_REFUSED
        mov QWORD PTR [rbx], rax
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L207:
        mov rax, QWORD PTR [rbp+24]
        push rax
        call f_tm_whose
        add rsp, 8
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-16], rax
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp+16]
        mov QWORD PTR [rbp-48], rax
L209:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-48]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L211
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-16]
        mov QWORD PTR [rbp-56], rax
L212:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L214
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_vt_work
        add rsp, 24
L213:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L212
L214:
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-16]
        mov QWORD PTR [rbp-64], rax
L215:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-64]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L217
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L218
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_vt_get
        add rsp, 16
        pop rbx
        mov QWORD PTR [rbx], rax
L218:
L216:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L215
L217:
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, QWORD PTR [rbp-16]
        mov QWORD PTR [rbp-72], rax
L220:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L222
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L223
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 32
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        mov QWORD PTR [rbx], rax
L223:
L221:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L220
L222:
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp+24]
        push rax
        mov rax, 16
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        pop rbx
        mov QWORD PTR [rbx], rax
L210:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L209
L211:
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_name:
        push rbp
        mov rbp, rsp
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L225
        movabs rax, OFFSET s_24
        mov rsp, rbp
        pop rbp
        ret
L225:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L227
        movabs rax, OFFSET s_25
        mov rsp, rbp
        pop rbp
        ret
L227:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L229
        movabs rax, OFFSET s_26
        mov rsp, rbp
        pop rbp
        ret
L229:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 3
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L231
        movabs rax, OFFSET s_27
        mov rsp, rbp
        pop rbp
        ret
L231:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 4
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L233
        movabs rax, OFFSET s_28
        mov rsp, rbp
        pop rbp
        ret
L233:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 5
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L235
        movabs rax, OFFSET s_29
        mov rsp, rbp
        pop rbp
        ret
L235:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 6
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L237
        movabs rax, OFFSET s_30
        mov rsp, rbp
        pop rbp
        ret
L237:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 7
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L239
        movabs rax, OFFSET s_31
        mov rsp, rbp
        pop rbp
        ret
L239:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L241
        movabs rax, OFFSET s_32
        mov rsp, rbp
        pop rbp
        ret
L241:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 9
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L243
        movabs rax, OFFSET s_33
        mov rsp, rbp
        pop rbp
        ret
L243:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L245
        movabs rax, OFFSET s_34
        mov rsp, rbp
        pop rbp
        ret
L245:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 11
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L247
        movabs rax, OFFSET s_35
        mov rsp, rbp
        pop rbp
        ret
L247:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 12
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L249
        movabs rax, OFFSET s_36
        mov rsp, rbp
        pop rbp
        ret
L249:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 13
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L251
        movabs rax, OFFSET s_37
        mov rsp, rbp
        pop rbp
        ret
L251:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 14
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L253
        movabs rax, OFFSET s_38
        mov rsp, rbp
        pop rbp
        ret
L253:
        movabs rax, OFFSET s_39
        mov rsp, rbp
        pop rbp
        ret
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
f_vt_list:
        push rbp
        mov rbp, rsp
        sub rsp, 40
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-8], rax
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-40], rax
L255:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L257
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_vt_at
        add rsp, 16
        mov QWORD PTR [rbp-24], rax
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        mov QWORD PTR [rbp-32], rax
        movabs rax, OFFSET s_40
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_tm_putn
        add rsp, 8
        movabs rax, OFFSET s_4
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_vt_name
        add rsp, 8
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L258
        movabs rax, OFFSET s_41
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 8
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_putn
        add rsp, 8
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 5
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L262
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L262
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 14
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L262:
        test rax, rax
        jz L260
        movabs rax, OFFSET s_42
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
L260:
L258:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 11
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L263
        movabs rax, OFFSET s_43
        push rax
        call f_tm_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_tm_putn
        add rsp, 8
L263:
        call f_tm_nl
L256:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L255
L257:
        mov rax, 0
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
L265:
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L266
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp+16], rax
        jmp L265
L266:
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
        jz L267
        mov rax, 45
        call rt_putc
        mov rax, QWORD PTR [rbp+16]
        neg rax
        mov QWORD PTR [rbp+16], rax
L267:
        mov rax, QWORD PTR [rbp+16]
        push rax
        mov rax, 10
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L269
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
L269:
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
L271:
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L273
        mov rax, QWORD PTR [rbp+24]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp+16]
        movzx rax, BYTE PTR [rax]
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L273:
        test rax, rax
        jz L272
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
        jmp L271
L272:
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
L274:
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
        jz L275
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L274
L275:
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
L276:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L278
        mov rax, 32
        call rt_putc
L277:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L276
L278:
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
        jz L279
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L279:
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
L281:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L283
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
        jz L284
        mov rax, QWORD PTR [rbp-16]
        mov rsp, rbp
        pop rbp
        ret
L284:
L282:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L281
L283:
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
        jz L286
        mov rax, QWORD PTR [rbp+24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_44
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L286:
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
        movabs rax, OFFSET s_45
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
        movabs rax, OFFSET s_46
        push rax
        call f_puts
        add rsp, 8
        mov rax, 2
        mov QWORD PTR [rbp-8], rax
        mov rax, 100
        mov QWORD PTR [rbp-32], rax
L288:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-32]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L290
        mov rax, 2
        mov QWORD PTR [rbp-16], rax
        mov rax, 1
        mov QWORD PTR [rbp-24], rax
L291:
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
        jz L292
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
        jz L293
        mov rax, 0
        mov QWORD PTR [rbp-24], rax
        jmp L292
L293:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L291
L292:
        mov rax, QWORD PTR [rbp-24]
        test rax, rax
        jz L295
        mov rax, 32
        call rt_putc
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_putn
        add rsp, 8
L295:
L289:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L288
L290:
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
        movabs rax, OFFSET s_47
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
L297:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L299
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
L298:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L297
L299:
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
L300:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L302
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
L301:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L300
L302:
        movabs rax, OFFSET s_48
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
        jz L303
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L303:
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
        movabs rax, OFFSET s_49
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_MOVES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_50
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
        jz L305
        movabs rax, OFFSET s_51
        mov QWORD PTR [rbp+16], rax
L305:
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
        jz L307
        mov rax, 31
        mov QWORD PTR [rbp-8], rax
L307:
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-40], rax
L309:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L311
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
L310:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L309
L311:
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
L312:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-48]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L314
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
L315:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L317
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
        jz L318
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
L318:
L316:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-24], rax
        jmp L315
L317:
L313:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L312
L314:
        movabs rax, OFFSET s_52
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET b_WORK
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_53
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
        movabs rax, OFFSET s_54
        push rax
        call f_puts
        add rsp, 8
        mov rax, 64
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_55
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
        movabs rax, OFFSET s_56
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
        movabs rax, OFFSET s_57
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
        movabs rax, OFFSET s_58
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
        movabs rax, OFFSET s_59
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
        movabs rax, OFFSET s_60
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
        movabs rax, OFFSET s_61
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
        jz L320
        movabs rax, OFFSET s_62
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L320:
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
        jz L322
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
        jz L324
        movabs rbx, OFFSET g_OWNER
        mov rax, QWORD PTR [rbx]
        push rax
        call f_tm_may
        add rsp, 8
        mov QWORD PTR [rbp-16], rax
L324:
L322:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 64
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L326
        movabs rax, OFFSET s_63
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L326:
        movabs rax, OFFSET s_64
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
        movabs rax, OFFSET s_65
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_66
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
L328:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L329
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
        jz L330
        jmp L328
L330:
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
        jz L334
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 57
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L334:
        test rax, rax
        jz L332
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 48
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L333
L332:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 97
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L337
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 102
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L337:
        test rax, rax
        jz L335
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 87
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L336
L335:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 65
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L340
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 70
        pop rbx
        cmp rbx, rax
        setle al
        movzx rax, al
L340:
        test rax, rax
        jz L338
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 55
        pop rbx
        sub rbx, rax
        mov rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L339
L338:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 46
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L341
        mov rax, -1
        mov rsp, rbp
        pop rbp
        ret
L341:
L339:
L336:
L333:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L343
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
L343:
        jmp L328
L329:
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
        jz L345
        call f_room
        mov rsp, rbp
        pop rbp
        ret
L345:
        mov rax, 72
        mov QWORD PTR [rbp-8], rax
        movabs rax, OFFSET s_67
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-16], rax
L347:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L348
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
        jz L349
        movabs rax, OFFSET s_68
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L349:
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
        jmp L347
L348:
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
        jz L351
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
        jz L351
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
        jz L351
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
L351:
        mov QWORD PTR [rbp-40], rax
        mov rax, QWORD PTR [rbp-40]
        test rax, rax
        jz L352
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
        jz L352
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-8]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L352
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L352
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 16
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L352:
        mov QWORD PTR [rbp-40], rax
        mov rax, 0
        mov QWORD PTR [rbp-48], rax
        mov rax, QWORD PTR [rbp-40]
        test rax, rax
        jz L353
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
L353:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L355
        mov rax, 0
        mov QWORD PTR [rbp-64], rax
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-72], rax
L357:
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, QWORD PTR [rbp-72]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L359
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
L358:
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-64], rax
        jmp L357
L359:
L355:
L360:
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
        jz L362
        jmp L361
L362:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L366
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L366:
        test rax, rax
        jz L364
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-16]
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-56]
        pop rbx
        mov BYTE PTR [rbx], al
L364:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-16], rax
        jmp L360
L361:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L369
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L369:
        test rax, rax
        jz L367
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L370
        mov rax, QWORD PTR [rbp-48]
        push rax
        call f_tm_take
        add rsp, 8
L370:
        movabs rax, OFFSET s_69
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L367:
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
        movabs rax, OFFSET s_70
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
        movabs rax, OFFSET s_71
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_72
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
        jz L372
        movabs rax, OFFSET s_73
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L372:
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
        jz L374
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
L374:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L376
        movabs rax, OFFSET s_74
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L376:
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
L378:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L379
        mov rax, 0
        mov QWORD PTR [rbp-32], rax
        mov rax, 5
        mov QWORD PTR [rbp-40], rax
L380:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-40]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L382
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
L381:
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-32], rax
        jmp L380
L382:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 40
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L378
L379:
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 1
        pop rbx
        sub rbx, rax
        mov rax, rbx
        movabs rbx, OFFSET g_COUNT
        mov QWORD PTR [rbx], rax
        movabs rax, OFFSET s_75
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
        jz L383
        movabs rax, OFFSET s_76
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L383:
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
        movabs rax, OFFSET s_77
        push rax
        call f_say
        add rsp, 8
        call f_tm_list
        movabs rax, OFFSET s_78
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
        movabs rax, OFFSET s_79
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
        movabs rax, OFFSET s_80
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_81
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
        jz L385
        movabs rax, OFFSET s_82
        push rax
        call f_say
        add rsp, 8
        jmp L386
L385:
        movabs rax, OFFSET s_83
        push rax
        call f_say
        add rsp, 8
L386:
        movabs rax, OFFSET s_84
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
        movabs rax, OFFSET s_85
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_86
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
        movabs rax, OFFSET s_87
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
        movabs rax, OFFSET s_88
        push rax
        call f_puts
        add rsp, 8
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_89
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
f_circuits:
        push rbp
        mov rbp, rsp
        sub rsp, 88
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L387
        movabs rax, OFFSET s_90
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L387:
        movabs rax, OFFSET s_91
        push rax
        call f_say
        add rsp, 8
        mov rax, 7
        push rax
        mov rax, 8
        push rax
        call f_vt_new
        add rsp, 16
        mov QWORD PTR [rbp-8], rax
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        push rax
        mov rax, 1
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        mov rax, 1
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 2
        push rax
        mov rax, 1
        push rax
        mov rax, 0
        push rax
        mov rax, 0
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 3
        push rax
        mov rax, 4
        push rax
        mov rax, 0
        push rax
        mov rax, 1
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 4
        push rax
        mov rax, 4
        push rax
        mov rax, 3
        push rax
        mov rax, 2
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 5
        push rax
        mov rax, 2
        push rax
        mov rax, 0
        push rax
        mov rax, 1
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 6
        push rax
        mov rax, 2
        push rax
        mov rax, 3
        push rax
        mov rax, 2
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 7
        push rax
        mov rax, 3
        push rax
        mov rax, 5
        push rax
        mov rax, 6
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        push rax
        mov rax, 1
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        mov rax, 1
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 2
        push rax
        mov rax, 1
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_vt_list
        add rsp, 8
        movabs rax, OFFSET s_92
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 4
        push rax
        call f_vt_get
        add rsp, 16
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_93
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 7
        push rax
        call f_vt_get
        add rsp, 16
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_say
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        push rax
        mov rax, 12
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        mov rax, 10
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 2
        push rax
        mov rax, 0
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        movabs rax, OFFSET s_94
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 4
        push rax
        call f_vt_get
        add rsp, 16
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_95
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 7
        push rax
        call f_vt_get
        add rsp, 16
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_say
        add rsp, 8
        mov rax, 7
        push rax
        mov rax, 3
        push rax
        call f_vt_new
        add rsp, 16
        mov QWORD PTR [rbp-16], rax
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 0
        push rax
        mov rax, 3
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        push rax
        mov rax, 10
        push rax
        mov rax, 2
        push rax
        mov rax, 0
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 2
        push rax
        mov rax, 6
        push rax
        mov rax, 1
        push rax
        mov rax, 0
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 10
        push rax
        call f_vt_run
        add rsp, 16
        movabs rax, OFFSET s_96
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 1
        push rax
        call f_vt_get
        add rsp, 16
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_say
        add rsp, 8
        mov rax, 7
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
        mov rax, 7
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
        mov QWORD PTR [rbp-32], rax
        mov rax, 7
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
        mov QWORD PTR [rbp-40], rax
        mov rax, 0
        mov QWORD PTR [rbp-48], rax
        mov rax, 8
        mov QWORD PTR [rbp-80], rax
L389:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-80]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L391
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 5
        pop rbx
        imul rax, rbx
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        pop rbx
        mov QWORD PTR [rbx], rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        push rax
        mov rax, 255
        push rax
        mov rax, QWORD PTR [rbp-48]
        pop rbx
        sub rbx, rax
        mov rax, rbx
        pop rbx
        mov QWORD PTR [rbx], rax
L390:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-48], rax
        jmp L389
L391:
        mov rax, 7
        push rax
        mov rax, 3
        push rax
        call f_vt_new
        add rsp, 16
        mov QWORD PTR [rbp-56], rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 0
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 2
        push rax
        mov rax, 13
        push rax
        mov rax, 0
        push rax
        mov rax, 1
        push rax
        call f_vt_set
        add rsp, 40
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 2
        push rax
        mov rax, QWORD PTR [rbp-40]
        push rax
        call f_vt_put
        add rsp, 24
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        mov rax, 0
        mov QWORD PTR [rbp-64], rax
        mov rax, 0
        mov QWORD PTR [rbp-48], rax
        mov rax, 8
        mov QWORD PTR [rbp-88], rax
L392:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, QWORD PTR [rbp-88]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L394
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        mov rax, QWORD PTR [rbp-32]
        push rax
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 8
        pop rbx
        imul rax, rbx
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        pop rbx
        xor rax, rbx
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L395
        mov rax, QWORD PTR [rbp-64]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-64], rax
L395:
L393:
        mov rax, QWORD PTR [rbp-48]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-48], rax
        jmp L392
L394:
        movabs rax, OFFSET s_97
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-64]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_98
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-40]
        mov rax, QWORD PTR [rax]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_99
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-40]
        push rax
        mov rax, 56
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_22
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_100
        push rax
        call f_say
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 3
        push rax
        mov rax, 4
        push rax
        mov rax, 0
        push rax
        mov rax, 9
        push rax
        call f_vt_set
        add rsp, 40
        movabs rax, OFFSET s_101
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L397
        movabs rax, OFFSET s_102
        jmp L398
L397:
        movabs rax, OFFSET s_103
L398:
        push rax
        call f_say
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 3
        push rax
        mov rax, 4
        push rax
        mov rax, 0
        push rax
        mov rax, 6
        push rax
        call f_vt_set
        add rsp, 40
        movabs rax, OFFSET s_104
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L399
        movabs rax, OFFSET s_102
        jmp L400
L399:
        movabs rax, OFFSET s_103
L400:
        push rax
        call f_say
        add rsp, 8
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
        mov QWORD PTR [rbp-72], rax
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        push rax
        mov rax, QWORD PTR [rbp-72]
        push rax
        call f_vt_put
        add rsp, 24
        movabs rax, OFFSET s_105
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-56]
        push rax
        mov rax, 1
        push rax
        call f_vt_run
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L401
        movabs rax, OFFSET s_102
        jmp L402
L401:
        movabs rax, OFFSET s_103
L402:
        push rax
        call f_say
        add rsp, 8
        mov rax, 7
        push rax
        call f_tm_leave
        add rsp, 8
        mov rax, 8
        push rax
        call f_tm_leave
        add rsp, 8
        movabs rax, OFFSET s_106
        push rax
        call f_puts
        add rsp, 8
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_107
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
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L403:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L405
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
        movabs rax, OFFSET s_40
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
L404:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L403
L405:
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
        movabs rax, OFFSET s_108
        push rax
        call f_say
        add rsp, 8
        mov rax, 0
        mov QWORD PTR [rbp-8], rax
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        mov QWORD PTR [rbp-24], rax
L406:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, QWORD PTR [rbp-24]
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
        test rax, rax
        jz L408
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
        jz L411
        mov rax, QWORD PTR [rbp-16]
        mov rax, QWORD PTR [rax]
        push rax
        movabs rax, OFFSET s_109
        push rax
        call f_same
        add rsp, 16
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L411:
        test rax, rax
        jz L409
        movabs rax, OFFSET s_40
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
        movabs rax, OFFSET s_110
        push rax
        call f_run
        add rsp, 16
L409:
L407:
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L406
L408:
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
L412:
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
        jz L414
        jmp L412
L414:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 13
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L416
        jmp L413
L416:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 8
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jnz L420
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 127
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
L420:
        test rax, rax
        jz L418
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setg al
        movzx rax, al
        test rax, rax
        jz L421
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
L421:
        jmp L412
L418:
        mov rax, QWORD PTR [rbp-16]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setge al
        movzx rax, al
        test rax, rax
        jz L425
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 78
        pop rbx
        cmp rbx, rax
        setl al
        movzx rax, al
L425:
        test rax, rax
        jz L423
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
L423:
        jmp L412
L413:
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
L426:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L428
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L428:
        test rax, rax
        jz L427
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L426
L427:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L429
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
L431:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L432
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L431
L432:
L429:
        movabs rax, OFFSET b_LINE
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L433
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L433:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_111
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L435
        movabs rax, OFFSET s_112
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_113
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_114
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_115
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_116
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_117
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_118
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_119
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_120
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_121
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_122
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_123
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_124
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L435:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_125
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L437
        call f_listing
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L437:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_126
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L439
        call f_selftest
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L439:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_127
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L441
        mov rax, 0
        mov rsp, rbp
        pop rbp
        ret
L441:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_128
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L443
        call f_room
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L443:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_129
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L445
        call f_load
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L445:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_130
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L447
        mov rax, QWORD PTR [rbp-8]
        push rax
        call f_drop
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L447:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_131
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L449
        call f_tm_list
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L449:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_132
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L451
        call f_tm_check
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_107
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L451:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_133
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L453
        call f_trial
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L453:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_134
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L455
        call f_circuits
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L455:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_135
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jnz L459
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_136
        push rax
        call f_same
        add rsp, 16
L459:
        test rax, rax
        jz L457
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
        jz L460
        movabs rax, OFFSET s_73
        push rax
        call f_say
        add rsp, 8
        jmp L461
L460:
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_136
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L462
        movabs rax, OFFSET s_137
        push rax
        call f_puts
        add rsp, 8
        mov rax, QWORD PTR [rbp-24]
        mov rax, QWORD PTR [rax]
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_138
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
        movabs rax, OFFSET s_139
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
        jmp L463
L462:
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
        jz L464
        movabs rax, OFFSET s_140
        push rax
        call f_say
        add rsp, 8
        jmp L465
L464:
        mov rax, QWORD PTR [rbp-24]
        push rax
        mov rax, 24
        pop rbx
        add rax, rbx
        mov rax, QWORD PTR [rax]
        push rax
        call f_say
        add rsp, 8
L465:
L463:
L461:
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L457:
        movabs rax, OFFSET b_LINE
        mov QWORD PTR [rbp-16], rax
        movabs rax, OFFSET b_LINE
        push rax
        movabs rax, OFFSET s_141
        push rax
        call f_same
        add rsp, 16
        test rax, rax
        jz L466
        mov rax, QWORD PTR [rbp-8]
        mov QWORD PTR [rbp-16], rax
L468:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 0
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
        test rax, rax
        jz L470
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        setne al
        movzx rax, al
L470:
        test rax, rax
        jz L469
        mov rax, QWORD PTR [rbp-8]
        push rax
        mov rax, 1
        pop rbx
        add rax, rbx
        mov QWORD PTR [rbp-8], rax
        jmp L468
L469:
        mov rax, QWORD PTR [rbp-8]
        movzx rax, BYTE PTR [rax]
        push rax
        mov rax, 32
        pop rbx
        cmp rbx, rax
        sete al
        movzx rax, al
        test rax, rax
        jz L471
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
L471:
L466:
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
        jz L473
        movabs rax, OFFSET s_142
        push rax
        call f_say
        add rsp, 8
        mov rax, 1
        mov rsp, rbp
        pop rbp
        ret
L473:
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
        movabs rax, OFFSET s_143
        push rax
        movabs rax, OFFSET s_144
        push rax
        movabs rax, OFFSET s_145
        push rax
        movabs rax, OFFSET s_146
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_147
        push rax
        movabs rax, OFFSET s_144
        push rax
        movabs rax, OFFSET s_148
        push rax
        movabs rax, OFFSET s_149
        push rax
        mov rax, 0
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_150
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_152
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hello
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_153
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_154
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_primes
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_155
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_156
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_fib
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_157
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_158
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_total
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_159
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_160
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_hanoi
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_161
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_162
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_sort
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_163
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_164
        push rax
        mov rax, 0
        push rax
        movabs rax, OFFSET f_bits
        push rax
        call f_put
        add rsp, 40
        movabs rax, OFFSET s_109
        push rax
        movabs rax, OFFSET s_151
        push rax
        movabs rax, OFFSET s_165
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
        movabs rax, OFFSET s_166
        push rax
        call f_puts
        add rsp, 8
        movabs rax, OFFSET s_0
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_167
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_COUNT
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_168
        push rax
        call f_say
        add rsp, 8
        movabs rax, OFFSET s_169
        push rax
        call f_puts
        add rsp, 8
        movabs rbx, OFFSET g_TM_BYTES
        mov rax, QWORD PTR [rbx]
        push rax
        call f_putn
        add rsp, 8
        movabs rax, OFFSET s_170
        push rax
        call f_say
        add rsp, 8
        call f_selftest
L475:
        movabs rax, OFFSET s_171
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
        jz L477
        jmp L476
L477:
        jmp L475
L476:
        movabs rax, OFFSET s_172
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
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top:
bss_end:
