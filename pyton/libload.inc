; libload.inc - a library object of compiled PyTon linked into this program (NinuxOS v3.2.12; T122 way 2, PARADIGM 6.3).
; py2asm puts this file into a program that says `from libload import lib_load`.
;
;   L = lib_load("strs")          the object strs (made by py2asm --library) -> {name: function}, or None
;   L["shout"]("hi")              called as any function value of the program
;
; The library's DATA (pyton/py2asm.py, Compiler.library):
;   +0 'PLIB'  +4 dd 1  +8 dd the code's size  +12 dd where its entry is (in the code)
;   +16 dd how many fix-ups  +20 dd where they are  +24 dd where the names are  +28 dd the whole size
;   +32 the code (and its texts), then the fix-ups: dd at, dd the name (from the start), dd (the end of the instruction - at)
; The code is copied into memory of its own (not the heap: the collector does not look there), every place that names a
; function or a value of this program's runtime (rt_..., sys_...) is given its address, and the entry - a function the
; library compiler made, `return {"name": name, ...}` - is called: its answer is lib_load's.
; The library holds functions only (no values of its own at the top): what it makes lives in this program's heap.

rt_lib_load:                            ; rdi = the name (a text) -> rax = a dict, or None
        test dil, 1
        jnz .none
        cmp qword [rdi], 1
        jne .none
        add rdi, 16
        call plat_lib_find              ; -> rax = the library's DATA, or 0
        test rax, rax
        jz .none
        mov rdi, rax
        jmp rt_lib_link
.none:
        lea rax, [rel rt_none]
        ret

rt_lib_link:                            ; rdi = the library's DATA -> rax = what its entry gives, or None
        push rbx
        push r12
        push r13
        push r14
        push r15
        mov rbx, rdi
        cmp dword [rbx], 'PLIB'
        jne .bad
        cmp dword [rbx + 4], 1
        jne .bad
        mov edi, [rbx + 8]
        call plat_alloc_code
        test rax, rax
        jz .bad
        mov r12, rax                    ; where the code is now
        mov rdi, r12
        lea rsi, [rbx + 32]
        mov ecx, [rbx + 8]
        rep movsb
        mov r13d, [rbx + 16]
        mov r14d, [rbx + 20]
        add r14, rbx
.fix:
        test r13, r13
        jz .run
        mov edi, [r14 + 4]
        add rdi, rbx
        call rt_lib_find                ; -> rax = the address of that name here, or 0
        test rax, rax
        jz .bad
        mov ecx, [r14]
        lea r8, [r12 + rcx]
        mov edx, [r14 + 8]
        add rdx, r8
        sub rax, rdx
        movsxd rdx, eax                 ; further than 2 GB: it cannot be named from there
        cmp rdx, rax
        jne .bad
        mov [r8], eax
        add r14, 12
        dec r13
        jmp .fix
.run:
        mov rdi, r12                    ; v3.4.52 (T69): the code in place and named - from now never written
        call plat_code_done
        mov eax, [rbx + 12]
        add rax, r12
        call rax
        jmp .out
.bad:
        lea rax, [rel rt_none]
.out:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbx
        ret

rt_lib_find:                            ; rdi = a name (ends with 0) -> rax = its address in this program, or 0
        push rbx
        lea rsi, [rel rt_lib_names]
        xor ebx, ebx
.name:
        cmp byte [rsi], 0
        je .no
        xor ecx, ecx
.same:
        mov al, [rsi + rcx]
        cmp al, [rdi + rcx]
        jne .next
        inc rcx
        test al, al
        jnz .same
        lea rax, [rel rt_lib_syms]
        lea rax, [rax + rbx*8]
        call rax
        pop rbx
        ret
.next:
        cmp byte [rsi], 0
        lea rsi, [rsi + 1]
        jne .next
        inc rbx
        jmp .name
.no:
        xor eax, eax
        pop rbx
        ret

%ifdef PLAT_WIN64
plat_alloc_code:                        ; rdi = bytes -> rax (0: none). Near this program (the code names it within 2 GB):
        push rbp                        ; tried at every 1 MB after its end
        mov rbp, rsp
        push rbx
        push r12
        and rsp, -16
        sub rsp, 32
        mov r12, rdi
        lea rbx, [rel pe_end]
        add rbx, 0xFFFFF
        and rbx, -0x100000
.try:
        mov rcx, rbx
        mov rdx, r12
        mov r8d, 0x3000                 ; reserve and commit
        mov r9d, 0x40                   ; read, write and run
        call [rel VirtualAlloc]
        test rax, rax
        jnz .done
        add rbx, 0x100000
        lea rax, [rel pe_end]
        mov rcx, rbx
        sub rcx, rax
        cmp rcx, 0x40000000
        jb .try
        xor eax, eax
.done:
        lea rsp, [rbp - 16]
        pop r12
        pop rbx
        pop rbp
        ret

plat_lib_find:                          ; rdi = a name -> rax = the DATA of the library put into this program, or 0
        lea rsi, [rel rt_lib_blobs]     ; (on Windows there is no cabinet: py2asm put the libraries named by
.blob:                                  ;  lib_load("...") into the program itself)
        mov eax, [rsi]
        test eax, eax
        jz .no
        xor ecx, ecx
.same:
        mov dl, [rsi + 8 + rcx]
        cmp dl, [rdi + rcx]
        jne .next
        inc rcx
        test dl, dl
        jnz .same
        mov eax, [rsi + 4]
        add rax, rsi
        ret
.next:
        mov eax, [rsi]
        add rsi, rax
        jmp .blob
.no:
        xor eax, eax
        ret
plat_code_done:                         ; (Windows: the code stays as VirtualAlloc gave it)
        ret
%else
plat_code_done:                         ; NinuxOS (v3.4.52, T69): rdi = the code - its pages closed to writing (bit 61)
        bts rdi, 61
        jmp plat_alloc

plat_alloc_code:                        ; NinuxOS (v3.3.35, T69): memory whose pages may be run - bit 62 of the size
        bts rdi, 62                     ; asks it; the rest of the program's memory is never run (NX)
        jmp plat_alloc

plat_lib_find:                          ; rdi = a name -> rax = the DATA of that object of the cabinet, or 0
        call ninux_find_copy            ; v3.4.57 (T70): a copy in the program's own memory
        test rax, rax
        jz .no
        add rax, [rax + 0x10]
.no:
        ret
%endif
