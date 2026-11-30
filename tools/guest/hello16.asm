; hello16.asm - the first guest of NinuxOS (v3.2.49, kernel/Guest.kasm): real mode at guest-physical 0x1000.
; nasm -f bin -o hello16.bin hello16.asm ; its bytes are written into kernel/Guest.kasm as they come out.
        bits 16
        org 0x1000
start:  mov si, line
        call say
        mov eax, 0x4E494E58             ; "XNIN": who is my host? (CPUID exits: the host answers)
        cpuid
        mov [0x1F00], ebx
        mov [0x1F04], ecx
        mov [0x1F08], edx               ; (0x1F0C stays 0: the end of the text)
        mov si, 0x1F00
        call say
        mov si, done
        call say
        hlt
        jmp $-1
say:    lodsb                           ; each letter written to port 0xE9: each OUT exits, the host prints it
        test al, al
        jz .end
        out 0xE9, al
        jmp say
.end:   ret
line:   db "  the guest says: hello from real mode, under NinuxOS's VT-x. Who is my host? ", 0
done:   db 10, 0
