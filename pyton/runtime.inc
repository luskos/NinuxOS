; runtime.inc - what every PyTon program made by py2asm needs under it (NinuxOS v2.9.60).
; The small, fast part is here in assembly; everything else (texts, lists, dicts, fractions,
; str(), methods ...) is written in PyTon itself, in prelude.py, and compiled with the program.
;
; A VALUE is 64 bits:
;   a whole number n   -> n*2 + 1            (the lowest bit is 1; 63 bits of number)
;   anything else      -> the address of a block (the lowest bit is 0); its first 8 bytes say what it is:
;       1 text    [1][length][the bytes ..., 0]
;       2 list    [2][length][room][address of the items]
;       3 dict    [3][0][the list of keys][the list of values]
;       4 float   [4][the 8 bytes of a double]
;       5 tuple   like a list
;       6 None    rt_none          7 bool   rt_true / rt_false   [7][0 or 1]
;       8 function [8][code][values it takes][values it keeps][values it needs][kept values, default values]
;       9 set     like a list, every value once
;
; Calling:  the functions here take their values in rdi, rsi, rdx, rcx and give the result in rax;
;           they keep rbx, rbp, r12-r15.  A compiled PyTon function (f_NAME) takes its values on the
;           stack, pushed first to last, and the caller takes them off again.
; The platform file gives:  plat_alloc (rdi bytes -> rax), plat_write (rdi address, rsi length),
;           plat_read (rdi address, rsi room -> rax length), plat_exit (rdi code), plat_abort.
; Memory: a block nothing points at any more is given back and used again (rt_collect, v3.0.20).

T_INT   equ 0
T_STR   equ 1
T_LIST  equ 2
T_DICT  equ 3
T_FLOAT equ 4
T_TUPLE equ 5
T_NONE  equ 6
T_BOOL  equ 7
T_FUNC  equ 8
T_SET   equ 9

RT_CHUNK equ 0x100000                   ; memory is asked from the system 1 MB at a time

%macro RT_BOOL 0                        ; al = 0 / 1  ->  rax = rt_false / rt_true, and back
        test al, al
        lea rax, [rel rt_true]
        lea rcx, [rel rt_false]
        cmovz rax, rcx
        ret
%endmacro

%macro RT_BOTH_INT 1                    ; go to %1 unless rdi and rsi are both whole numbers
        mov eax, edi
        and eax, esi
        test al, 1
        jz %1
%endmacro

%macro RT_SLOW2 1                       ; the PyTon function %1 (a, b) does the work
        push rdi
        push rsi
        call %1
        add rsp, 16
        ret
%endmacro

; ---------------------------------------------------------------- start, memory, errors

rt_start:                               ; run the lines at the top of the program
        call f___main__
        ret

; Memory (v3.0.20): blocks that nothing points at any more are given back.
;   Every block has 16 bytes in front of it: its whole size, and a mark word - 'NXMEM' in the
;   upper bytes, bit 0 "something points at it", bit 1 "free", bit 2 "looked through".
;   A free block keeps the address of the next free one in its first 8 bytes.
;   Memory comes from the system a chunk at a time (rt_chunks: where each starts and ends).
;   When a chunk is full, and enough was taken since the last time, rt_collect looks for what
;   is still pointed at - from the stack, the registers and the program's own data, then from
;   block to block - and everything else becomes free and is used again first.
;   It does not know what is a pointer: any 8 bytes that hold the address of a block count
;   (also the address of a text's letters, which the system functions are given). A number that
;   happens to look like one only keeps a block longer.
RT_MAGIC  equ 0x4E584D454D000000
RT_CHUNKS equ 256

rt_alloc:                               ; rdi = bytes -> rax = a zeroed block
        add rdi, 31                     ; (keeps every register but rax, rcx, rdx, rdi)
        and rdi, -16                    ; with the 16 bytes in front
        mov eax, 32                     ; never smaller than a free block has to be
        cmp rdi, rax
        cmovb rdi, rax
        push rbx
        push rsi
        mov rbx, rdi
%ifdef RT_STRESS                        ; (nasm -DRT_STRESS: look before every block - slow, for finding mistakes)
        call rt_collect
%endif
.again:
        lea rsi, [rel rt_free]          ; first: a free block that is big enough
.walk:
        mov rax, [rsi]
        test rax, rax
        jz .bump
        mov rdx, [rax]
        cmp rdx, rbx
        jae .take
        lea rsi, [rax + 16]
        jmp .walk
.take:
        sub rdx, rbx
        cmp rdx, 48
        jb .whole
        lea rcx, [rax + rbx]            ; what is over stays free, in the same place of the list
        mov [rcx], rdx
        mov rdi, RT_MAGIC + 2
        mov [rcx + 8], rdi
        mov rdi, [rax + 16]
        mov [rcx + 16], rdi
        mov [rsi], rcx
        mov [rax], rbx
        jmp .got
.whole:
        mov rdi, [rax + 16]
        mov [rsi], rdi
        jmp .got
.bump:                                  ; then: the rest of the present chunk
        mov rax, [rel rt_heap_ptr]
        test rax, rax
        jz .more
        lea rdx, [rax + rbx]
        cmp rdx, [rel rt_heap_end]
        ja .more
        mov [rel rt_heap_ptr], rdx
        mov [rax], rbx
.got:
        mov rdi, RT_MAGIC
        mov [rax + 8], rdi
        mov rcx, [rax]
        add [rel rt_since], rcx
        sub rcx, 16
        shr rcx, 3
        lea rdi, [rax + 16]
        mov rdx, rdi
        xor eax, eax
        rep stosq
        mov rax, rdx
        pop rsi
        pop rbx
        ret
.more:                                  ; the chunk is full: look for what can be given back,
        cmp byte [rel rt_gc_off], 0     ; if enough was taken since the last look
        jne .chunk
        mov rax, [rel rt_since]
        cmp rax, [rel rt_wait]
        jb .chunk
        call rt_collect
        mov qword [rel rt_since], 0
        mov rax, [rel rt_heap_all]      ; the next look: when half of what the program holds was taken again
        shr rax, 1
        mov rcx, RT_CHUNK / 2
        cmp rax, rcx
        cmovb rax, rcx
        mov [rel rt_wait], rax
        jmp .again
.chunk:                                 ; a new chunk. What is left of the present one becomes a free block
        mov rax, [rel rt_heap_ptr]
        test rax, rax
        jz .ask
        mov rdx, [rel rt_heap_end]
        sub rdx, rax
        cmp rdx, 48
        jb .close
        mov [rax], rdx
        mov rdi, RT_MAGIC + 2
        mov [rax + 8], rdi
        mov rdi, [rel rt_free]
        mov [rax + 16], rdi
        mov [rel rt_free], rax
        add rax, rdx
        mov [rel rt_heap_ptr], rax
.close:
        mov rcx, [rel rt_chunks_n]      ; its record: used up to here
        test rcx, rcx
        jz .ask
        shl rcx, 4
        lea rdx, [rel rt_chunks]
        mov rax, [rel rt_heap_ptr]
        mov [rdx + rcx - 8], rax
.ask:
        mov rax, RT_CHUNK
        cmp rbx, rax
        cmova rax, rbx
        push rax
        push r8
        push r9
        push r10
        push r11
        mov rdi, rax
        call plat_alloc
        pop r11
        pop r10
        pop r9
        pop r8
        pop rcx
        test rax, rax
        jz .none
        mov [rel rt_heap_ptr], rax
        lea rdx, [rax + rcx]
        mov [rel rt_heap_end], rdx
        add [rel rt_heap_all], rcx
        mov rdx, [rel rt_chunks_n]
        cmp rdx, RT_CHUNKS
        jae .unknown
        shl rdx, 4
        lea rdi, [rel rt_chunks]
        mov [rdi + rdx], rax
        mov qword [rdi + rdx + 8], 0    ; 0: the present chunk - used up to rt_heap_ptr
        inc qword [rel rt_chunks_n]
        jmp .again
.unknown:
        mov byte [rel rt_gc_off], 1     ; more chunks than the table holds: nothing is given back any more
        jmp .again
.none:
        lea rdi, [rel rt_msg_memory]
        jmp rt_fail

rt_collect:                             ; give back every block nothing points at; keeps every register
        cmp qword [rel rt_stack_top], 0
        je .not
        push rax
        push rcx
        push rdx
        push rbx
        push rbp
        push rsi
        push rdi
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        mov rsi, rsp                    ; what the stack holds, the registers just put there among it
        mov rdx, [rel rt_stack_top]
        call rt_mark_range
        RT_ROOTS                        ; the program's own data: rsi = where it starts, rdx = where it ends
        add rsi, 7
        and rsi, -8
        call rt_mark_range
.pass:                                  ; from block to block, until nothing new is found
        xor r15d, r15d
        xor r13d, r13d
.pass_chunk:
        cmp r13, [rel rt_chunks_n]
        jae .pass_end
        call rt_chunk
.pass_block:
        cmp rbx, r14
        jae .pass_next
        mov rax, [rbx + 8]
        and eax, 7
        cmp eax, 1                      ; pointed at, not looked through yet
        jne .pass_step
        or byte [rbx + 8], 4
        lea rsi, [rbx + 16]
        mov rdx, rbx
        add rdx, [rbx]
        call rt_mark_range
        mov r15d, 1
.pass_step:
        add rbx, [rbx]
        jmp .pass_block
.pass_next:
        inc r13
        jmp .pass_chunk
.pass_end:
        test r15d, r15d
        jnz .pass
        mov qword [rel rt_free], 0      ; the rest is free
        xor r13d, r13d
.sweep_chunk:
        cmp r13, [rel rt_chunks_n]
        jae .done
        call rt_chunk
        xor r12d, r12d                  ; the free block just before this one, if they touch
.sweep_block:
        cmp rbx, r14
        jae .sweep_next
        mov rcx, [rbx]                  ; its size
        mov rax, [rbx + 8]
        test al, 2
        jnz .free
        test al, 1
        jz .free
        mov rax, RT_MAGIC               ; kept: the marks are taken off
        mov [rbx + 8], rax
        xor r12d, r12d
        jmp .sweep_step
.free:
        test r12, r12
        jz .free_new
        add [r12], rcx                  ; it grows the free block before it
        jmp .sweep_step
.free_new:
        mov rax, RT_MAGIC + 2
        mov [rbx + 8], rax
        mov rax, [rel rt_free]
        mov [rbx + 16], rax
        mov [rel rt_free], rbx
        mov r12, rbx
.sweep_step:
        add rbx, rcx
        jmp .sweep_block
.sweep_next:
        inc r13
        jmp .sweep_chunk
.done:
        inc qword [rel rt_collects]
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdi
        pop rsi
        pop rbp
        pop rbx
        pop rdx
        pop rcx
        pop rax
.not:
        ret

rt_chunk:                               ; r13 = the number of a chunk -> rbx = its first block, r14 = its used end
        mov rax, r13
        shl rax, 4
        lea rcx, [rel rt_chunks]
        mov rbx, [rcx + rax]
        mov r14, [rcx + rax + 8]
        test r14, r14
        jnz .have
        mov r14, [rel rt_heap_ptr]
.have:
        ret

rt_mark_range:                          ; rsi .. rdx: every 8 bytes that hold the address of a block mark it
.next:
        cmp rsi, rdx
        jae .done
        mov rax, [rsi]
        add rsi, 8
        test al, 15
        jnz .number
        call rt_mark_one
        sub rax, 16                     ; or the address of the letters of a text
        call rt_mark_one
        jmp .next
.number:                                ; v3.4.59 (T126): a block the program holds as a number (a picture, 2 p + 1) is
        mov rcx, rax                    ; its too - before, only the last picture made stayed, the others were given
        and ecx, 31                     ; back and made again under them (Engine's Temporal: depths over colours)
        cmp ecx, 1
        jne .next
        sar rax, 1
        call rt_mark_one
        jmp .next
.done:
        ret

rt_mark_one:                            ; rax = perhaps the address of a block; keeps rax, rsi, rdx
        lea rcx, [rax - 16]
        mov r8, [rel rt_chunks_n]
        lea r9, [rel rt_chunks]
.chunk:
        test r8, r8
        jz .no
        cmp rax, [r9]                   ; (the address itself, not the one 16 before it: a small number must not wrap round)
        jbe .other
        mov r11, [r9 + 8]
        test r11, r11
        jnz .end
        mov r11, [rel rt_heap_ptr]
.end:
        cmp rax, r11
        jae .other
        mov r10, [rcx + 8]              ; in this chunk: is it the start of a block that is in use?
        test r10b, 2
        jnz .no
        shr r10, 24
        mov r11, RT_MAGIC >> 24
        cmp r10, r11
        jne .no
        or byte [rcx + 8], 1
        ret
.other:
        add r9, 16
        dec r8
        jmp .chunk
.no:
        ret

rt_fail:                                ; rdi = a zero-ended text: say it and stop the program
        push rdi
        lea rdi, [rel rt_msg_error]
        mov esi, rt_msg_error_len
        call plat_write
        pop rdi
        xor esi, esi
.len:
        cmp byte [rdi + rsi], 0
        je .say
        inc rsi
        jmp .len
.say:
        call plat_write
        lea rdi, [rel rt_msg_nl]
        mov esi, 1
        call plat_write
        jmp plat_abort

rt_err_type:
        lea rdi, [rel rt_k_type]
        lea rsi, [rel rt_m_type]
        jmp rt_raise
rt_err_index:
        lea rdi, [rel rt_k_index]
        lea rsi, [rel rt_m_index]
        jmp rt_raise
rt_err_index_type:
        lea rdi, [rel rt_k_type]
        lea rsi, [rel rt_m_index_type]
        jmp rt_raise
rt_err_zero:
        lea rdi, [rel rt_k_zero]
        lea rsi, [rel rt_m_zero]
        jmp rt_raise
rt_err_call:
        lea rdi, [rel rt_k_type]
        lea rsi, [rel rt_m_call]
        jmp rt_raise
rt_err_count:
        lea rdi, [rel rt_k_type]
        lea rsi, [rel rt_m_count]
        jmp rt_raise

; ---------------------------------------------------------------- try / except
; A try keeps four values in its function's frame: [0] rsp, [8] rbp, [16] where its except
; starts, [24] the try around it. rt_handler points at the innermost one.

rt_raise:                               ; rdi = the kind (a text: 'ValueError'), rsi = the message (a text)
        mov [rel rt_exc_kind], rdi
        mov [rel rt_exc_msg], rsi
rt_reraise:
        mov rax, [rel rt_handler]
        test rax, rax
        jz .nobody
        mov rcx, [rax + 24]
        mov [rel rt_handler], rcx
        mov rsp, [rax]
        mov rbp, [rax + 8]
        jmp [rax + 16]
.nobody:                                ; no try around it: say it and stop the program
        lea rdi, [rel rt_msg_error]
        mov esi, rt_msg_error_len
        call plat_write
        mov rax, [rel rt_exc_kind]
        lea rdi, [rax + 16]
        mov rsi, [rax + 8]
        call plat_write
        lea rdi, [rel rt_msg_colon]
        mov esi, 2
        call plat_write
        mov rax, [rel rt_exc_msg]
        lea rdi, [rax + 16]
        mov rsi, [rax + 8]
        call plat_write
        lea rdi, [rel rt_msg_nl]
        mov esi, 1
        call plat_write
        jmp plat_abort

; ---------------------------------------------------------------- functions as values

rt_func_new:                            ; rdi = code, rsi = values it takes, rdx = kept, rcx = defaults
        push rdi
        push rsi
        push rdx
        push rcx
        lea rdi, [rdx + rcx]
        shl rdi, 3
        add rdi, 40
        call rt_alloc
        pop rcx
        pop rdx
        pop rsi
        pop rdi
        mov qword [rax], T_FUNC
        mov [rax + 8], rdi
        mov [rax + 16], rsi
        mov [rax + 24], rdx
        sub rsi, rcx
        mov [rax + 32], rsi
        ret

rt_call_check:                          ; r10 = the function, rdi = how many values were pushed
        test r10b, 1                    ; -> rax = how many default values to push, rdx = the first of them
        jnz rt_err_call
        cmp qword [r10], T_FUNC
        jne rt_err_call
        mov rcx, [r10 + 16]
        cmp rdi, rcx
        ja rt_err_count
        mov rax, rcx
        sub rax, rdi
        sub rcx, [r10 + 32]
        cmp rax, rcx
        ja rt_err_count
        sub rcx, rax
        add rcx, [r10 + 24]
        lea rdx, [r10 + 40 + rcx*8]
        ret

; ---------------------------------------------------------------- true or not

rt_truth:                               ; rdi = a value -> rax = 1 if it counts as true, else 0
        test dil, 1
        jz .block
        xor eax, eax
        cmp rdi, 1
        setne al
        ret
.block:
        mov rax, [rdi]
        cmp rax, T_NONE
        je .no
        cmp rax, T_BOOL
        je .bool
        cmp rax, T_FLOAT
        je .float
        cmp rax, T_DICT
        jne .length
        mov rdi, [rdi + 16]
.length:
        xor eax, eax
        cmp qword [rdi + 8], 0
        setne al
        ret
.bool:
        mov rax, [rdi + 8]
        ret
.no:
        xor eax, eax
        ret
.float:
        pxor xmm0, xmm0
        ucomisd xmm0, [rdi + 8]
        setne al
        setp cl
        or al, cl
        movzx eax, al
        ret

rt_not:
        call rt_truth
        test al, al
        lea rax, [rel rt_false]
        lea rcx, [rel rt_true]
        cmovz rax, rcx
        ret

; ---------------------------------------------------------------- arithmetic

rt_add:
        RT_BOTH_INT .slow
        lea rax, [rdi + rsi - 1]
        ret
.slow:  RT_SLOW2 p__add

rt_sub:
        RT_BOTH_INT .slow
        mov rax, rdi
        sub rax, rsi
        inc rax
        ret
.slow:  RT_SLOW2 p__sub

rt_mul:
        RT_BOTH_INT .slow
        mov rax, rdi
        sar rax, 1
        lea rcx, [rsi - 1]
        imul rax, rcx
        inc rax
        ret
.slow:  RT_SLOW2 p__mul

rt_div:
        RT_SLOW2 p__truediv

rt_pow:
        RT_SLOW2 p__pow

rt_floordiv:                            ; as in Python: rounds down, towards minus infinity
        RT_BOTH_INT .slow
        mov rax, rdi
        sar rax, 1
        mov rcx, rsi
        sar rcx, 1
        test rcx, rcx
        jz rt_err_zero
        cqo
        idiv rcx
        test rdx, rdx
        jz .done
        mov r8, rdx
        xor r8, rcx
        jns .done
        dec rax
.done:
        lea rax, [rax*2 + 1]
        ret
.slow:  RT_SLOW2 p__floordiv

rt_mod:                                 ; as in Python: the sign of the divisor
        RT_BOTH_INT .slow
        mov rax, rdi
        sar rax, 1
        mov rcx, rsi
        sar rcx, 1
        test rcx, rcx
        jz rt_err_zero
        cqo
        idiv rcx
        test rdx, rdx
        jz .done
        mov r8, rdx
        xor r8, rcx
        jns .done
        add rdx, rcx
.done:
        lea rax, [rdx*2 + 1]
        ret
.slow:  RT_SLOW2 p__mod

rt_neg:
        test dil, 1
        jz .slow
        mov eax, 2
        sub rax, rdi
        ret
.slow:
        push rdi
        call p__neg
        add rsp, 8
        ret

rt_invert:
        test dil, 1
        jz rt_err_type
        mov rax, rdi
        neg rax
        ret

rt_and:
        RT_BOTH_INT rt_bits_and
        mov rax, rdi
        and rax, rsi
        ret

rt_or:
        RT_BOTH_INT rt_bits_or
        mov rax, rdi
        or rax, rsi
        ret

rt_xor:
        RT_BOTH_INT rt_bits_xor
        mov rax, rdi
        xor rax, rsi
        or rax, 1
        ret

%macro RT_BITS 2                        ; sets and True / False: prelude.py does it
rt_bits_%1:
        push rdi
        push rsi
        push %2
        call p__bitop
        add rsp, 24
        ret
%endmacro
        RT_BITS and, 1
        RT_BITS or, 3
        RT_BITS xor, 5

rt_shl:
        RT_BOTH_INT rt_err_type
        mov rcx, rsi
        sar rcx, 1
        lea rax, [rdi - 1]
        shl rax, cl
        or rax, 1
        ret

rt_shr:
        RT_BOTH_INT rt_err_type
        mov rcx, rsi
        sar rcx, 1
        mov rax, rdi
        sar rax, cl
        or rax, 1
        ret

; ---------------------------------------------------------------- comparing

rt_eq:
        cmp rdi, rsi
        je .yes
        RT_BOTH_INT .slow
        lea rax, [rel rt_false]
        ret
.yes:
        lea rax, [rel rt_true]
        ret
.slow:  RT_SLOW2 p__eq

rt_ne:
        call rt_eq
        lea rcx, [rel rt_true]
        cmp rax, rcx
        lea rax, [rel rt_false]
        cmovne rax, rcx
        ret

rt_lt:
        RT_BOTH_INT .slow
        cmp rdi, rsi
        setl al
        RT_BOOL
.slow:  RT_SLOW2 p__lt

rt_le:
        RT_BOTH_INT .slow
        cmp rdi, rsi
        setle al
        RT_BOOL
.slow:  RT_SLOW2 p__le

rt_gt:
        xchg rdi, rsi
        jmp rt_lt

rt_ge:
        xchg rdi, rsi
        jmp rt_le

rt_is:
        cmp rdi, rsi
        sete al
        RT_BOOL

rt_isnot:
        cmp rdi, rsi
        setne al
        RT_BOOL

rt_in:                                  ; rdi = what is looked for, rsi = where
        push rsi
        push rdi
        call p__contains
        add rsp, 16
        ret

rt_notin:
        call rt_in
        mov rdi, rax
        jmp rt_not

; ---------------------------------------------------------------- texts, lists, dicts

rt_len:                                 ; -> a whole number (as a value)
        test dil, 1
        jnz rt_err_type
        mov rax, [rdi]
        cmp rax, T_DICT
        jne .check
        mov rdi, [rdi + 16]
.check:
        cmp rax, T_FLOAT
        je rt_err_type
        cmp rax, T_SET
        je .ok
        cmp rax, T_NONE
        jae rt_err_type
.ok:
        mov rax, [rdi + 8]
        lea rax, [rax*2 + 1]
        ret

rt_str_new:                             ; rdi = length (a plain number) -> a text of zero bytes
        push rdi
        add rdi, 17
        call rt_alloc
        pop rcx
        mov qword [rax], T_STR
        mov [rax + 8], rcx
        ret

rt_cstr:                                ; rdi = a zero-ended text (0: none) -> a text value
        test rdi, rdi
        jnz .count
        lea rdi, [rel rt_msg_nl + 1]    ; an empty text
.count:
        push rdi
        xor ecx, ecx
.next:
        cmp byte [rdi + rcx], 0
        je .make
        inc rcx
        jmp .next
.make:
        push rcx
        mov rdi, rcx
        call rt_str_new
        pop rcx
        pop rsi
        lea rdi, [rax + 16]
        rep movsb
        ret

rt_getitem:                             ; rdi = the thing, rsi = the index or the key
        test dil, 1
        jnz rt_err_type
        mov rax, [rdi]
        cmp rax, T_DICT
        je .dict
        test sil, 1
        jz rt_err_index_type
        mov rcx, rsi
        sar rcx, 1
        mov rdx, [rdi + 8]
        test rcx, rcx
        jns .from_start
        add rcx, rdx
.from_start:
        cmp rcx, rdx
        jae rt_err_index
        cmp rax, T_STR
        je .text
        cmp rax, T_LIST
        je .list
        cmp rax, T_TUPLE
        jne rt_err_type
.list:
        mov rax, [rdi + 24]
        mov rax, [rax + rcx*8]
        ret
.text:
        movzx r8d, byte [rdi + 16 + rcx]
        push r8
        mov edi, 1
        call rt_str_new
        pop r8
        mov [rax + 16], r8b
        ret
.dict:  RT_SLOW2 p__dict_get

rt_setitem:                             ; rdi = the thing, rsi = the index or the key, rdx = the value
        test dil, 1
        jnz rt_err_type
        mov rax, [rdi]
        cmp rax, T_DICT
        je .dict
        cmp rax, T_LIST
        jne rt_err_type
        test sil, 1
        jz rt_err_index_type
        mov rcx, rsi
        sar rcx, 1
        mov r8, [rdi + 8]
        test rcx, rcx
        jns .from_start
        add rcx, r8
.from_start:
        cmp rcx, r8
        jae rt_err_index
        mov rax, [rdi + 24]
        mov [rax + rcx*8], rdx
        lea rax, [rel rt_none]
        ret
.dict:
        push rdi
        push rsi
        push rdx
        call p__dict_set
        add rsp, 24
        ret

rt_list_new:                            ; rdi = room (a plain number) -> an empty list
        cmp rdi, 4
        jae .room
        mov edi, 4
.room:
        push rdi
        shl rdi, 3
        call rt_alloc
        push rax
        mov edi, 32
        call rt_alloc
        pop rdx
        pop rcx
        mov qword [rax], T_LIST
        mov qword [rax + 8], 0
        mov [rax + 16], rcx
        mov [rax + 24], rdx
        ret

rt_list_push:                           ; rdi = the list, rsi = a value -> rax = the list
        mov rcx, [rdi + 8]
        cmp rcx, [rdi + 16]
        jb .fits
        push rdi
        push rsi
        mov rdi, [rdi + 16]
        shl rdi, 4                      ; twice the room, 8 bytes each
        call rt_alloc
        pop rsi
        pop rdi
        mov rcx, [rdi + 8]
        mov r8, [rdi + 24]
        xor edx, edx
.copy:
        cmp rdx, rcx
        jae .copied
        mov r9, [r8 + rdx*8]
        mov [rax + rdx*8], r9
        inc rdx
        jmp .copy
.copied:
        mov [rdi + 24], rax
        shl qword [rdi + 16], 1
.fits:
        mov rcx, [rdi + 8]
        mov rax, [rdi + 24]
        mov [rax + rcx*8], rsi
        inc qword [rdi + 8]
        mov rax, rdi
        ret

rt_dict_new:
        xor edi, edi
        call rt_list_new
        push rax
        xor edi, edi
        call rt_list_new
        push rax
        mov edi, 32
        call rt_alloc
        pop rdx
        pop rcx
        mov qword [rax], T_DICT
        mov [rax + 16], rcx
        mov [rax + 24], rdx
        ret

rt_float_new:                           ; xmm0 -> a float value
        sub rsp, 8
        movsd [rsp], xmm0
        mov edi, 16
        call rt_alloc
        movsd xmm0, [rsp]
        add rsp, 8
        mov qword [rax], T_FLOAT
        movsd [rax + 8], xmm0
        ret

; ---------------------------------------------------------------- what prelude.py is built on
; (called from PyTon by their names with a "_": _type(x) is i_type, and so on)

i_type:                                 ; 0 number, 1 text, 2 list, 3 dict, 4 float, 5 tuple, 6 None, 7 bool
        test dil, 1
        jz .block
        mov eax, 1
        ret
.block:
        mov rax, [rdi]
        lea rax, [rax*2 + 1]
        ret

i_str_new:
        sar rdi, 1
        jmp rt_str_new

i_sget:                                 ; (text, i) -> the byte
        sar rsi, 1
        movzx eax, byte [rdi + 16 + rsi]
        lea rax, [rax*2 + 1]
        ret

i_sset:                                 ; (text, i, byte)
        sar rsi, 1
        sar rdx, 1
        mov [rdi + 16 + rsi], dl
        lea rax, [rel rt_none]
        ret

i_heap:                                 ; how many bytes the program has asked from the system
        mov rax, [rel rt_heap_all]
        lea rax, [rax*2 + 1]
        ret

i_lget:                                 ; (list, i) with no checks
        sar rsi, 1
        mov rax, [rdi + 24]
        mov rax, [rax + rsi*8]
        ret

i_lset:
        sar rsi, 1
        mov rax, [rdi + 24]
        mov [rax + rsi*8], rdx
        lea rax, [rel rt_none]
        ret

i_lsetlen:
        sar rsi, 1
        mov [rdi + 8], rsi
        lea rax, [rel rt_none]
        ret

i_list_new:
        sar rdi, 1
        jmp rt_list_new

i_dkeys:
        mov rax, [rdi + 16]
        ret

i_dvals:
        mov rax, [rdi + 24]
        ret

i_settype:                              ; (block, kind): a list becomes a tuple
        sar rsi, 1
        mov [rdi], rsi
        mov rax, rdi
        ret

i_bval:                                 ; True / False -> 1 / 0
        mov rax, [rdi + 8]
        lea rax, [rax*2 + 1]
        ret

i_fadd:
        movsd xmm0, [rdi + 8]
        addsd xmm0, [rsi + 8]
        jmp rt_float_new
i_fsub:
        movsd xmm0, [rdi + 8]
        subsd xmm0, [rsi + 8]
        jmp rt_float_new
i_fmul:
        movsd xmm0, [rdi + 8]
        mulsd xmm0, [rsi + 8]
        jmp rt_float_new
i_fdiv:
        movsd xmm0, [rdi + 8]
        divsd xmm0, [rsi + 8]
        jmp rt_float_new
i_fsqrt:
        sqrtsd xmm0, [rdi + 8]
        jmp rt_float_new
i_flt:
        movsd xmm0, [rdi + 8]
        ucomisd xmm0, [rsi + 8]
        setb al
        RT_BOOL
i_feq:
        movsd xmm0, [rdi + 8]
        ucomisd xmm0, [rsi + 8]
        sete al
        setnp cl
        and al, cl
        RT_BOOL
i_i2f:
        sar rdi, 1
        cvtsi2sd xmm0, rdi
        jmp rt_float_new
i_f2i:                                  ; towards zero
        cvttsd2si rax, [rdi + 8]
        lea rax, [rax*2 + 1]
        ret

i_write:                                ; (text): out it goes
        mov rsi, [rdi + 8]
        lea rdi, [rdi + 16]
        call plat_write
        lea rax, [rel rt_none]
        ret

i_readline:                             ; -> a text, without the end of the line
        mov edi, 512
        call rt_str_new
        push rax
        lea rdi, [rax + 16]
        mov esi, 511
        call plat_read
        pop rdx
        test rax, rax
        jns .trim
        xor eax, eax
.trim:
        test rax, rax
        jz .done
        movzx ecx, byte [rdx + 16 + rax - 1]
        cmp cl, 10
        je .cut
        cmp cl, 13
        jne .done
.cut:
        dec rax
        mov byte [rdx + 16 + rax], 0
        jmp .trim
.done:
        mov [rdx + 8], rax
        mov rax, rdx
        ret

i_exit:
        sar rdi, 1
        jmp plat_exit

i_error:                                ; (text): raise Exception(text)
        mov rsi, rdi
        lea rdi, [rel rt_k_exception]
        jmp rt_raise

; ---------------------------------------------------------------- the fixed values and the texts

RT_DATA
        align 16
rt_none:        dq T_NONE, 0
rt_true:        dq T_BOOL, 1
rt_false:       dq T_BOOL, 0
rt_heap_ptr:    dq 0
rt_heap_end:    dq 0
rt_heap_all:    dq 0                    ; how much was asked from the system
rt_free:        dq 0                    ; the first free block
rt_since:       dq 0                    ; taken since the last look for what can be given back
rt_wait:        dq RT_CHUNK / 2         ; so much must be taken before the next look
rt_collects:    dq 0
rt_stack_top:   dq 0                    ; where the program's part of the stack starts (the platform sets it)
rt_chunks_n:    dq 0
%ifdef RT_NO_GC
rt_gc_off:      db 1                    ; (nasm -DRT_NO_GC: memory is never given back, as before v3.0.20)
%else
rt_gc_off:      db 0
%endif
        align 8
rt_chunks:      times RT_CHUNKS * 2 dq 0
rt_msg_error:   db 'PyTon: '
rt_msg_error_len equ $ - rt_msg_error
rt_msg_nl:      db 10, 0
rt_msg_colon:   db ': '
rt_msg_memory:  db 'no memory left', 0
rt_handler:     dq 0
rt_exc_kind:    dq 0
rt_exc_msg:     dq 0
%macro RT_TEXT_OBJ 2                    ; a text value that is always there
        align 8
%1:     dq T_STR, %%end - %%start
%%start: db %2
%%end:  db 0
%endmacro
        RT_TEXT_OBJ rt_k_exception, 'Exception'
        RT_TEXT_OBJ rt_k_type, 'TypeError'
        RT_TEXT_OBJ rt_k_index, 'IndexError'
        RT_TEXT_OBJ rt_k_zero, 'ZeroDivisionError'
        RT_TEXT_OBJ rt_m_type, 'this cannot be done with a value of this kind'
        RT_TEXT_OBJ rt_m_index, 'the index is outside the list or the text'
        RT_TEXT_OBJ rt_m_index_type, 'an index must be a whole number'
        RT_TEXT_OBJ rt_m_zero, 'division by zero'
        RT_TEXT_OBJ rt_m_call, 'this is not a function'
        RT_TEXT_OBJ rt_m_count, 'the function is called with the wrong number of values'
        align 8
RT_TEXT
