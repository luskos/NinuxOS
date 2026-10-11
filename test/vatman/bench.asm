; bench.asm - the pieces of machine code test/vatman/bench.py measures (T96). Windows x86-64:
; the values come in rcx, rdx, r8, r9. Assembled by NASM as plain bytes; a table of where each
; piece begins stands in front.
bits 64
default rel
start:
        dq row_vatman - start
        dq row_word - start
        dq row_wide - start
        dq circuit_driven - start
        dq circuit_code - start
again:
        dq 1                            ; how many times a row is worked in one call (bench.py writes it)

; rcx = the row the result goes to, rdx = row a, r8 = row b, r9 = how many words.
; As Vatman's row loop is written now (kernel/seed/Vatman.asmo, vt_work): for every word the place is
; worked out from its number, and the kind of the element is looked at before the two are joined.
row_vatman:
        push rbx
        push rsi
        push rdi
        mov rdi,[rel again]
row_vatman_again:
        mov esi,13                      ; the kind: a row XOR
        xor eax,eax
row_vatman_next:
        cmp rax,r9
        jae row_vatman_end
        mov r10,rax
        imul r10,r10,8
        mov rbx,[rdx+r10]
        cmp esi,14
        je row_vatman_not
        mov r11,rax
        imul r11,r11,8
        mov r11,[r8+r11]
        cmp esi,11
        jne row_vatman_or
        and rbx,r11
        jmp row_vatman_put
row_vatman_or:
        cmp esi,12
        jne row_vatman_xor
        or rbx,r11
        jmp row_vatman_put
row_vatman_xor:
        xor rbx,r11
        jmp row_vatman_put
row_vatman_not:
        not rbx
row_vatman_put:
        mov r10,rax
        imul r10,r10,8
        mov [rcx+r10],rbx
        inc rax
        jmp row_vatman_next
row_vatman_end:
        dec rdi
        jnz row_vatman_again
        pop rdi
        pop rsi
        pop rbx
        ret

; a plain loop, a word at a time
row_word:
        mov r11,[rel again]
row_word_again:
        xor eax,eax
row_word_next:
        cmp rax,r9
        jae row_word_end
        mov r10,[rdx+rax*8]
        xor r10,[r8+rax*8]
        mov [rcx+rax*8],r10
        inc rax
        jmp row_word_next
row_word_end:
        dec r11
        jnz row_word_again
        ret

; the wide instructions: four words (256 bits) at once
row_wide:
        shr r9,2
        mov r11,[rel again]
row_wide_again:
        mov r10,r9
        xor eax,eax
row_wide_next:
        test r10,r10
        jz row_wide_end
        vmovdqu ymm0,[rdx+rax]
        vpxor ymm0,ymm0,[r8+rax]
        vmovdqu [rcx+rax],ymm0
        add rax,32
        dec r10
        jmp row_wide_next
row_wide_end:
        dec r11
        jnz row_wide_again
        vzeroupper
        ret

; rcx = the elements of a circuit (five words each: what, link a, link b, nest, next), rdx = how many,
; r8 = ticks. Element by element: what it does is read, its two links followed, the result put
; into its nest.
circuit_driven:
        push rbx
circuit_driven_tick:
        test r8,r8
        jz circuit_driven_end
        xor r9d,r9d
        mov r10,rcx
circuit_driven_next:
        cmp r9,rdx
        jae circuit_driven_done
        mov rax,[r10]
        cmp rax,2
        jb circuit_driven_skip
        mov r11,[r10+8]
        lea r11,[r11+r11*4]
        mov r11,[rcx+r11*8+24]
        mov rbx,[r10+16]
        lea rbx,[rbx+rbx*4]
        mov rbx,[rcx+rbx*8+24]
        cmp rax,2
        jne circuit_driven_or
        and r11,rbx
        jmp circuit_driven_put
circuit_driven_or:
        cmp rax,3
        jne circuit_driven_xor
        or r11,rbx
        jmp circuit_driven_put
circuit_driven_xor:
        xor r11,rbx
circuit_driven_put:
        mov [r10+24],r11
circuit_driven_skip:
        add r10,40
        inc r9
        jmp circuit_driven_next
circuit_driven_done:
        dec r8
        jmp circuit_driven_tick
circuit_driven_end:
        pop rbx
        ret

; rcx = the same elements, rdx = ticks: the full adder as straight code - every nest still read
; from memory and written to memory, as code made from the circuit would do it.
circuit_code:
        test rdx,rdx
        jz circuit_code_end
        mov rax,[rcx+0*40+24]
        mov r8,[rcx+1*40+24]
        mov r9,[rcx+2*40+24]
        mov r10,rax
        xor r10,r8
        mov [rcx+3*40+24],r10
        mov r11,r10
        xor r11,r9
        mov [rcx+4*40+24],r11
        and rax,r8
        mov [rcx+5*40+24],rax
        and r10,r9
        mov [rcx+6*40+24],r10
        or rax,r10
        mov [rcx+7*40+24],rax
        dec rdx
        jmp circuit_code
circuit_code_end:
        ret
