; ninux_system.inc - the functions of NinuxOS a PyTon program calls by name, second part (v3.0.02).
; Included by platform_ninux.inc; the first part (fill, text, window, poll ...) is there.
; Read from the runtime of the programs v2.9.59 was shipped with; not tried in the system yet.
;
; More places of the system's table:
;       +0x10  the screen: rax = width, rdx = height                  (spawn passes them on)
;       +0x58  ob_count()
;       +0x60  the object number rdi -> its address (0: none)
;       +0x68  the object named rdi -> its address (0: none); its DATA is at address + [address+0x10]
;       +0x90  random(n)
;       +0xA0  ticks()
;       +0xE0  save an object: rdi = name, rsi = address, rdx = size (identity 0: the system gives it)
;       +0x118 programs: edi = 0 open (rsi object, rdx 'open', rcx, r8 = the screen),
;              0x0A kill (rsi name), 0x0E key_send (rsi key, rdx modifiers)
;       +0x128 a text into a 64-byte buffer: edi = the number of a system() name, or 1000 + a log line
;       +0x138 sound: edi = 2 play (rsi hertz, rdx ms), 3 stop; 1 a sound object (not connected)
;       +0x150 the network: edi = 0 state, 2 the answer into a buffer; 1 likely ask (not connected)
;              3 (v3.3.86) rsi = a text to the printer on USB
;       +0x80  call a socket of an object: rdi = object, rsi = the socket's name, rdx, rcx = two values
;              (read from Desktop, which asks a program's "draw" for its icon this way; not connected
;              yet - it is what a relay between two programs will stand on)
;       +0x20  a picture: rdi, rsi = x, y, rdx = the picture (width, height, dots), ecx bit 0: 0xFF00FF see-through
;       +0x28  a picture made to fit: rdi, rsi, rdx, rcx = x, y, width, height, r8 = the picture
;       +0xD0 / +0xD8  keep what the screen shows in a rectangle / put it back (and free it)
;       +0xE8  power: rdi = 0 off, else restart      +0xF0  the cabinet's counter of changes
;       +0x100 draw only inside a rectangle
;       +0x110 the cabinet's facts: edi = 0 how many objects it has itself; 2 (rsi = the number of a
;              drawer) -> rax its first object's number, rdx how many; 4 an object's rating; 7 ...
;       +0x118 more: edi = 2 (rsi place, rdx room of 48) the name of a task; 3 focus; 4 the counter of
;              changes; 5 the focused place; 6 whose turn it is; 1 how many places (8)
;   meaning not known yet: +0xA8 +0xF8
; v3.0.11, from the same places: ob_size, ob_data (+0x60), own_len, own_code (+0x70, +0x68),
;       text_meta (+0x70, +0x30), data_dump (+0x68, +0xE0).
; v3.0.13: load_image, save_image (Paint, Nest), sound_play (PyNamp), net_ask, net_answer,
;       net_state (Ask) - written after the runtime of those four programs.

%macro NINUX_SYSTEM_CODE 0
sys_admin_check:                        ; (ask) -> -1: no administrator's password is set; ask 0: 1 (one is set); ask 1:
        mov esi, edi                    ; the kernel asks for it in its own window - 1 right, 0 not (v3.3.06, T18)
        mov edi, 0x24
        NINUX_API 0x118
sys_battery:                            ; () -> per cent | state << 8 (1 in use, 2 charging, 128 on the mains); -1: no battery known
        mov edi, 0x10
        NINUX_API 0x118
sys_hw_text:                            ; (what, a text): the same place, for the things that take a text
        NINUX_API 0x158
sys_hw:                                 ; (what, a, b, c): ports, memory, the embedded controller, ACPI's tables.
        NINUX_API 0x158                 ; A place the table has only when the kernel itself runs the object
sys_ticks:                              ; 100 a second
        NINUX_API 0xA0
sys_random:                             ; (n) -> 0 .. n-1
        NINUX_API 0x90
sys_ob_count:                           ; how many objects the cabinet has
        NINUX_API 0x58
sys_screen_w:
        NINUX_API 0x10
sys_screen_h:
        mov rax, [rel ninux_api]
        call [rax + 0x10]
        mov rax, rdx
        ret

sys_load_text:                          ; (name) -> the DATA of that object as a text, or 0
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz ninux_nothing
        add rax, [rax + 0x10]
ninux_nothing:
        ret

sys_ob_meta:                            ; (number of the object, key) -> its META value, or 0
        push rsi
        mov rax, [rel ninux_api]
        call [rax + 0x60]
        jmp ninux_meta_value
sys_meta_of:                            ; (name of the object, key)
        push rsi
        mov rax, [rel ninux_api]
        call [rax + 0x68]
ninux_meta_value:                       ; v3.4.57 (T70): the value copied into my memory (the object itself may be
        pop rdx                         ; closed to me - ownpages); the object stays a handle the kernel reads
        test rax, rax
        jz ninux_nothing
        mov rsi, rax
        mov edi, 0x37
        lea rcx, [rel ninux_mv_buf]
        mov r8d, 4096
        NINUX_API 0x118

sys_system:                             ; (what) -> a text: "hour", "year", "cpu" ... (ninux_system_names)
        push rbx
        push r12
        push r13
        mov r12, rdi
        lea r13, [rel ninux_system_names]
        xor ebx, ebx
ninux_system_next:
        cmp byte [r13], 0
        je ninux_system_none
        mov rsi, r13
        mov rdi, r12
ninux_system_compare:
        mov al, [rsi]
        cmp al, [rdi]
        jne ninux_system_skip
        test al, al
        jz ninux_system_found
        inc rsi
        inc rdi
        jmp ninux_system_compare
ninux_system_skip:
        cmp byte [r13], 0
        lea r13, [r13 + 1]
        jne ninux_system_skip
        inc ebx
        jmp ninux_system_next
ninux_system_found:
        mov edi, 0x40
        call rt_alloc
        mov r12, rax
        mov edi, ebx
        mov rsi, r12
        mov rax, [rel ninux_api]
        call [rax + 0x128]
        mov rax, r12
        jmp ninux_system_out
ninux_system_none:
        xor eax, eax
ninux_system_out:
        pop r13
        pop r12
        pop rbx
        ret

sys_logline:                            ; (n) -> line n of the system's log, or an empty text
        push rbx
        push r12
        mov rbx, rdi
        mov edi, 0x40
        call rt_alloc
        mov r12, rax
        lea rdi, [rbx + 1000]
        mov rsi, r12
        mov rax, [rel ninux_api]
        call [rax + 0x128]
        test rax, rax
        jns ninux_logline_ok
        mov byte [r12], 0
ninux_logline_ok:
        mov rax, r12
        pop r12
        pop rbx
        ret

sys_spawn:                              ; (name): open that program in a window; -1: no such object
        push rbx
        push r12
        push r13
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        test rax, rax
        jz ninux_spawn_none
        mov rbx, rax
        mov rax, [rel ninux_api]
        call [rax + 0x10]               ; the screen: width, height
        mov r12, rax
        mov r13, rdx
        xor edi, edi
        mov rsi, rbx
        lea rdx, [rel ninux_open]
        mov rcx, r12
        mov r8, r13
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        jmp ninux_spawn_out
ninux_spawn_none:
        mov rax, -1
ninux_spawn_out:
        pop r13
        pop r12
        pop rbx
        ret

sys_kill:                               ; (name): close that program
        mov rsi, rdi
        mov edi, 0x0A
        NINUX_API 0x118
sys_key_send:                           ; (key, shift + ctrl*2 + alt*4): a key for the window underneath
        mov rdx, rsi
        mov rsi, rdi
        mov edi, 0x0E
        NINUX_API 0x118
sys_play:                               ; (hertz, milliseconds): a tone
        mov rdx, rsi
        mov rsi, rdi
        mov edi, 2
        NINUX_API 0x138
sys_sound_stop:
        mov edi, 3
        NINUX_API 0x138
sys_save_rating:                        ; (age): the rating the next saved object gets
        mov [rel ninux_rating], rdi
        ret

; ---- v3.0.11: for a folder on the desktop and for a file manager. None of these takes memory,
; ---- so the socket that draws an icon may call them every time the desktop is drawn.
sys_ob_size:                            ; (number of the object) -> its size in bytes
        mov rax, [rel ninux_api]
        call [rax + 0x60]
        test rax, rax
        jz ninux_nothing
        call ninux_head                 ; v3.4.57 (T70): its head copied
        mov rax, [rax + 0x08]
        ret
sys_ob_data:                            ; (number of the object) -> the length of its DATA
        mov rax, [rel ninux_api]
        call [rax + 0x60]
        test rax, rax
        jz ninux_nothing
        call ninux_head                 ; v3.4.57 (T70)
        mov rax, [rax + 0x58]
        ret

ninux_own:                              ; rdi = an ending -> rax = the object <my name><ending>, or 0
        push rbx                        ; (a name is 15 letters at most: what is over is cut)
        push r12
        mov r12, rdi
        mov rdi, [rel ninux_object]
        lea rsi, [rel ninux_key_name]
        mov rax, [rel ninux_api]
        call [rax + 0x70]
        lea rbx, [rel ninux_own_name]
        xor ecx, ecx
        test rax, rax
        jz ninux_own_ending
ninux_own_copy:
        mov dl, [rax + rcx]
        test dl, dl
        jz ninux_own_ending
        mov [rbx + rcx], dl
        inc ecx
        cmp ecx, 15
        jb ninux_own_copy
ninux_own_ending:
        cmp ecx, 15
        jae ninux_own_find
        mov dl, [r12]
        test dl, dl
        jz ninux_own_find
        mov [rbx + rcx], dl
        inc r12
        inc ecx
        jmp ninux_own_ending
ninux_own_find:
        mov byte [rbx + rcx], 0
        mov rdi, rbx
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        pop r12
        pop rbx
        ret
sys_own_len:                            ; (ending) -> the length of the DATA of <my name><ending>; 0: none
        call ninux_own
        test rax, rax
        jz ninux_nothing
        mov rax, [rax + 0x58]
        ret
sys_own_code:                           ; (ending, i) -> the code of letter i of that DATA; 0: beyond it
        push rsi
        call ninux_own
        pop rsi
        test rax, rax
        jz ninux_nothing
        cmp rsi, [rax + 0x58]
        jae ninux_own_beyond
        add rax, [rax + 0x10]
        movzx eax, byte [rax + rsi]
        ret
ninux_own_beyond:
        xor eax, eax
        ret

sys_text_meta:                          ; (x of the middle, y, key, colour): a value of my META, drawn
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        mov r13, rcx
        mov rdi, [rel ninux_object]
        mov rsi, rdx
        mov rax, [rel ninux_api]
        call [rax + 0x70]
        test rax, rax
        jz ninux_text_meta_out
        push rax                        ; v3.3.06: in Inter, as Desk2's own labels (white: with its soft shadow)
        mov rdx, rax
        mov r8d, 1
        xor r9d, r9d
        call ninux_lt_string
        pop rdx
        cmp rax, -1
        je ninux_text_meta_mono
        shr rax, 1
        sub rbx, rax
        sub r12, 2
        cmp r13d, 0xFFFFFF
        jne ninux_text_meta_ink
        push rdx
        lea rdi, [rbx + 1]
        lea rsi, [r12 + 1]
        xor ecx, ecx
        mov r8d, 1
        mov r9d, 1
        call ninux_lt_string
        pop rdx
        mov r13d, 0xFFFFFE              ; (a name on the wallpaper: white whatever the look)
ninux_text_meta_ink:
        mov rdi, rbx
        mov rsi, r12
        mov ecx, r13d
        mov r8d, 1
        mov r9d, 1
        call ninux_lt_string
        jmp ninux_text_meta_out
ninux_text_meta_mono:
        mov rax, rdx
        xor ecx, ecx
ninux_text_meta_length:
        cmp byte [rax + rcx], 0
        je ninux_text_meta_draw
        inc ecx
        jmp ninux_text_meta_length
ninux_text_meta_draw:
        shl ecx, 2                      ; a letter is 8 dots wide: half of the width
        sub rbx, rcx
        mov rdi, rbx
        mov rsi, r12
        mov rdx, rax
        mov rcx, r13
        call sys_text
ninux_text_meta_out:
        pop r13
        pop r12
        pop rbx
        ret

; ---- v3.0.13: pictures, a sound object, the network - as the runtime of v2.9.59 did them.
; A picture object: DATA = width (4 bytes), height (4), then a dot 4 bytes (0x00RRGGBB).
; A list here: [2][length][room][address of the items]; an item is a number as a value (n*2+1).
sys_load_image:                         ; (name, list) -> how many dots were put into the list
        push rbx
        push r12
        mov r12, rsi
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz ninux_image_none
        test r12b, 1
        jnz ninux_image_none
        mov rbx, [rax + 0x10]
        add rbx, rax
        mov eax, [rbx]
        mov ecx, [rbx + 4]
        imul rax, rcx
        mov rcx, [r12 + 8]
        cmp rax, rcx
        cmovb rcx, rax
        mov rdi, [r12 + 24]
        xor edx, edx
ninux_image_dot:
        cmp rdx, rcx
        jae ninux_image_done
        mov eax, [rbx + rdx*4 + 8]
        and eax, 0xFFFFFF
        lea rax, [rax*2 + 1]
        mov [rdi + rdx*8], rax
        inc rdx
        jmp ninux_image_dot
ninux_image_done:
        mov rax, rcx
        pop r12
        pop rbx
        ret
ninux_image_none:
        xor eax, eax
        pop r12
        pop rbx
        ret

sys_save_sound:                         ; v3.3.92 (T115): (name, list of samples -32768 .. 32767, 48 000 a second) -> as
        push rbx                        ; save_image says; the object's DATA is the sound device's own form (both
        push r12                        ; channels the same, 16 bits each), so sound_play plays it
        push r13
        push r14
        push r15
        push rbp
        mov r12, rdi
        mov r15, rsi
        test r15b, 1
        jnz ninux_image_bad
        mov rbx, [r15 + 8]
        test rbx, rbx
        jle ninux_image_bad
        lea rbp, [rbx*4]
        mov rdi, rbp
        call rt_alloc
        mov rsi, [r15 + 24]
        xor ecx, ecx
ninux_sound_pack:
        mov rdx, [rsi + rcx*8]
        sar rdx, 1
        cmp rdx, 32767
        jle ninux_sound_pack_hi
        mov edx, 32767
ninux_sound_pack_hi:
        cmp rdx, -32768
        jge ninux_sound_pack_lo
        mov rdx, -32768
ninux_sound_pack_lo:
        mov [rax + rcx*4], dx
        mov [rax + rcx*4 + 2], dx
        inc rcx
        cmp rcx, rbx
        jb ninux_sound_pack
        mov rdi, r12
        mov rsi, rax
        mov rcx, rbp
        lea r10, [rel ninux_meta_sound]
        mov r11d, ninux_meta_sound_end - ninux_meta_sound
        call ninux_save_sized
        jmp ninux_image_out
sys_save_image:                         ; (name, width, height, list) -> what the system says; -1: not saved
        push rbx
        push r12
        push r13
        push r14
        push r15
        push rbp
        mov r12, rdi
        mov r13, rsi
        mov r14, rdx
        mov r15, rcx
        test r15b, 1
        jnz ninux_image_bad
        mov rbx, r13
        imul rbx, r14
        test rbx, rbx
        jle ninux_image_bad
        cmp rbx, [r15 + 8]
        ja ninux_image_bad
        lea rbp, [rbx*4 + 8]            ; the length of the DATA
        mov rdi, rbp
        call rt_alloc
        mov [rax], r13d
        mov [rax + 4], r14d
        mov rsi, [r15 + 24]
        xor ecx, ecx
ninux_image_pack:
        mov rdx, [rsi + rcx*8]
        sar rdx, 1
        and edx, 0xFFFFFF
        mov [rax + rcx*4 + 8], edx
        inc rcx
        cmp rcx, rbx
        jb ninux_image_pack
        mov rdi, r12
        mov rsi, rax
        mov rcx, rbp
        lea r10, [rel ninux_meta_image]
        mov r11d, ninux_meta_image_end - ninux_meta_image
        call ninux_save_sized
        jmp ninux_image_out
ninux_image_bad:
        mov rax, -1
ninux_image_out:
        pop rbp
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbx
        ret

sys_sound_play:                         ; (name of a sound object, from which byte) -> how many bytes the
        push rbx                        ; device took (at most four seconds); 0: none, or busy, or the end
        push r12
        push r13
        mov r12, rsi
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz ninux_sound_none
        mov rbx, rax
        mov rcx, [rbx + 0x58]
        mov rsi, rbx
        add rsi, [rbx + 0x10]
        cmp rcx, 0x2C
        jb ninux_sound_from
        cmp dword [rsi], 0x46464952     ; 'RIFF': a WAV - the samples are its part 'data'
        jne ninux_sound_from
        lea r8, [rsi + rcx]
        lea rdx, [rsi + 0x0C]
ninux_sound_part:
        lea rax, [rdx + 8]
        cmp rax, r8
        ja ninux_sound_none
        mov eax, [rdx + 4]
        cmp dword [rdx], 0x61746164     ; 'data'
        je ninux_sound_data
        inc rax
        and rax, -2
        lea rdx, [rdx + rax + 8]
        jmp ninux_sound_part
ninux_sound_data:
        lea rsi, [rdx + 8]
        mov ecx, eax
        lea rax, [rsi + rcx]
        cmp rax, r8
        jbe ninux_sound_from
        mov rcx, r8
        sub rcx, rsi
ninux_sound_from:
        cmp r12, rcx
        jae ninux_sound_none
        add rsi, r12
        sub rcx, r12
        cmp rcx, 0xBB800
        jbe ninux_sound_whole
        mov ecx, 0xBB800
ninux_sound_whole:
        and rcx, -4
        jz ninux_sound_none
        mov r13, rcx
        mov edi, 1
        mov rdx, rcx
        mov rax, [rel ninux_api]
        call [rax + 0x138]
        test rax, rax
        jz ninux_sound_none
        mov rax, r13
        jmp ninux_sound_out
ninux_sound_none:
        xor eax, eax
ninux_sound_out:
        pop r13
        pop r12
        pop rbx
        ret

sys_net_ask:                            ; (address, port, what is asked)
        mov rcx, rdx
        mov rdx, rsi
        mov rsi, rdi
        mov edi, 1
        NINUX_API 0x150
sys_net_state:
        xor edi, edi
        NINUX_API 0x150
sys_usb_print:                          ; v3.3.86 (T103): (a text) -> 1 sent to the printer on USB, 0 none, 2 not taken
        mov rsi, rdi
        mov edi, 3
        NINUX_API 0x150
sys_net_answer:                         ; -> the answer so far, a text (64 KB of room, taken once)
        mov rax, [rel ninux_net_room]
        test rax, rax
        jnz ninux_net_have
        mov edi, 0x10000
        call rt_alloc
        mov [rel ninux_net_room], rax
ninux_net_have:
        mov byte [rax], 0
        mov edi, 2
        mov rsi, rax
        mov edx, 0x10000
        mov rax, [rel ninux_api]
        call [rax + 0x150]
        mov rax, [rel ninux_net_room]
        ret

; ---- v3.0.27: what the desktop stands on (read whole in the kernel: docs/DESKTOP.md) -----------
sys_image:                              ; (x, y, name of a picture object): draw it; 0xFF00FF is see-through
        push rdi
        push rsi
        mov rdi, rdx
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        pop rsi
        pop rdi
        test rax, rax
        jz ninux_nothing
        push rdi
        push rsi
        push rax
        mov rdi, rax                    ; v3.0.78: META "alpha:yes" - every dot's top byte says how solid it is
        lea rsi, [rel ninux_alpha_key]
        mov rax, [rel ninux_api]
        call [rax + 0x70]
        mov ecx, 1
        test rax, rax
        jz .plain
        cmp byte [rax], 'y'
        jne .plain
        mov ecx, 2
.plain:
        pop rax
        pop rsi
        pop rdi
        mov rdx, rax
        add rdx, [rax + 0x10]
        NINUX_API 0x20
ninux_alpha_key: db 'alpha', 0
sys_image_fit:                          ; (x, y, width, height, name): the picture made to fit that rectangle
        push rdi
        push rsi
        push rdx
        push rcx
        mov rdi, r8
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        pop rcx
        pop rdx
        pop rsi
        pop rdi
        test rax, rax
        jz ninux_nothing
        mov r8, rax
        add r8, [rax + 0x10]
        NINUX_API 0x28
sys_clip:                               ; (x, y, width, height): draw only inside this rectangle
        NINUX_API 0x100
sys_clip_off:                           ; the whole screen again
        mov rax, [rel ninux_api]
        call [rax + 0x10]
        mov rcx, rdx
        mov rdx, rax
        xor edi, edi
        xor esi, esi
        NINUX_API 0x100
sys_rect_save:                          ; (x, y, width, height) -> what the screen shows there, kept (a number to
        NINUX_API 0xD0                  ; give to rect_restore; 0: no memory)
sys_rect_restore:                       ; (the number): put it back on the screen; it can be put back once
        NINUX_API 0xD8
sys_cabinet_changes:                    ; -> a number that grows with every change of the cabinet
        NINUX_API 0xF0
sys_power:                              ; (0: power off, 1: restart)
        NINUX_API 0xE8
sys_ob_call:                            ; (name of an object, name of a socket, a, b): call the socket -> what it gave;
        push rsi                        ; -1: no such object
        push rdx
        push rcx
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        pop rcx
        pop rdx
        pop rsi
        test rax, rax
        jz ninux_call_none
        mov rdi, rax
        NINUX_API 0x80
ninux_call_none:
        mov rax, -1
        ret

sys_ob_call_on:                         ; (a program, one of its sockets, the name of an object or "", b): call the
        push rbx                        ; socket with that object itself as its first value (0 for "") -> what it
        push r12                        ; gave; -1: the program is not there. (NET's "context" and "popup" take this.)
        push r13
        push r14
        mov r12, rsi
        mov r13, rdx
        mov r14, rcx
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        test rax, rax
        jz ninux_on_none
        mov rbx, rax
        xor edx, edx
        cmp byte [r13], 0
        je ninux_on_call
        mov rdi, r13
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        mov rdx, rax
ninux_on_call:
        mov rdi, rbx
        mov rsi, r12
        mov rcx, r14
        mov rax, [rel ninux_api]
        call [rax + 0x80]
        jmp ninux_on_out
ninux_on_none:
        mov rax, -1
ninux_on_out:
        pop r14
        pop r13
        pop r12
        pop rbx
        ret
sys_ob_text:                            ; (a program, one of its sockets) -> the text the socket gives ("" if none)
        push rsi
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        pop rsi
        test rax, rax
        jz ninux_nothing
        mov rdi, rax
        xor edx, edx
        xor ecx, ecx
        mov rax, [rel ninux_api]
        call [rax + 0x80]
        cmp rax, -1
        jne ninux_text_ok
        xor eax, eax
ninux_text_ok:
        ret
sys_save_object:                        ; (name, a text that is its DATA, its META: "key:value" a line): keep it as an
        push rbx                        ; object of the cabinet with that META (a parcel of docs/PROTOCOLS.md, say)
        push r12
        push r13
        push r14
        mov r12, rdi
        mov r13, rsi
        mov r14, rdx
        xor ebx, ebx
ninux_object_length:
        cmp byte [r14 + rbx], 0
        je ninux_object_meta
        inc rbx
        jmp ninux_object_length
ninux_object_meta:
        lea rdi, [rbx + 2]              ; the META of an object: its lines, each ended by a zero, and one zero more
        call rt_alloc
        xor ecx, ecx
ninux_object_line:
        cmp rcx, rbx
        jae ninux_object_save
        mov dl, [r14 + rcx]
        cmp dl, 10
        jne ninux_object_put
        xor edx, edx
ninux_object_put:
        mov [rax + rcx], dl
        inc rcx
        jmp ninux_object_line
ninux_object_save:
        mov r10, rax
        lea r11, [rbx + 2]
        mov rdi, r12
        mov rsi, r13
        mov rcx, [r13 - 8]              ; v3.2.45: the DATA's own length (a PyTon text: [1][length][letters]) - a text with
        call ninux_save_sized           ; zeros in it (a picture, an archive unpacked by Zipper) is kept whole, not cut at its first zero
        pop r14
        pop r13
        pop r12
        pop rbx
        ret
sys_data_len:                           ; (name of an object) -> the length of its DATA; 0: none
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz ninux_nothing
        mov rax, [rax + 0x58]
        ret
sys_picture:                            ; (wide, tall) -> a picture of my own: that many dots, all black; drawn into
        push rbx                        ; with picture_strip / picture_dot / picture_fill and shown with picture_show (v3.1.19)
        push r12
        mov rbx, rdi
        mov r12, rsi
        imul rdi, rsi
        shl rdi, 2
        add rdi, 16
        call rt_alloc
        mov [rax], rbx
        mov [rax + 8], r12
        mov [rel ninux_picture_kept], rax
        pop r12
        pop rbx
        ret
sys_picture_tex:                        ; (picture, x, rows, column, colours, v): v3.3.08 (T99) - a column of a texture into
        push rbx                        ; column x of the picture: rows = y0 | y1 << 16 | the texture's height << 32;
        push r12                        ; column = where its dots are (a byte each, `height` of them); colours = 256 of
        push r13                        ; 4 bytes (a lighting of the game); v = where in the column row y0 begins (16.16)
        push r14                        ; | how far a row moves in it (16.16) << 32. The texture repeats downwards.
        cmp rsi, [rdi]
        jae .out
        mov r10, rdx
        and r10d, 0xFFFF                ; y0
        mov r11, rdx
        shr r11, 16
        and r11d, 0xFFFF                ; y1
        cmp r11, [rdi + 8]
        jbe .y1
        mov r11, [rdi + 8]
.y1:
        cmp r10, r11
        jae .out
        mov r12, rdx
        shr r12, 32
        shl r12, 16                     ; the height, 16.16
        test r12, r12
        jz .out
        mov r13, r9
        mov eax, r13d
        mov r13, rax                    ; v
        mov r14, r9
        shr r14, 32                     ; its step
        mov rbx, [rdi]
        mov rax, r10
        imul rax, rbx
        add rax, rsi
        lea r9, [rdi + rax * 4 + 16]    ; the first dot
        shl rbx, 2                      ; a row further
        sub r11, r10                    ; how many
.next:
        cmp r13, r12
        jb .in
        sub r13, r12
        jmp .next
.in:
        mov rax, r13
        shr rax, 16
        movzx eax, byte [rcx + rax]
        mov eax, [r8 + rax * 4]
        mov [r9], eax
        add r9, rbx
        add r13, r14
        dec r11
        jnz .next
.out:
        pop r14
        pop r13
        pop r12
        pop rbx
        ret
sys_picture_flat:                       ; (picture, x, rows, flat, colours, where): v3.3.08 (T99) - a floor or a ceiling
        push rbx                        ; seen in column x (the game's way: the view's middle row is the picture's, its
        push rbp                        ; focus half its width). rows = y0 | y1 << 9 | (the column's direction x, 16.16,
        push r12                        ; + 2^19) << 18 | (its y + 2^19) << 38; flat = 64 x 64 bytes; colours = the 32
        push r13                        ; lightings, 1024 bytes each; where = (x + 32768) | (y + 32768) << 16 | (the eye's
        push r14                        ; height over the plane + 32768) << 32 | the lighting of the room << 48
        push r15
        cmp rsi, [rdi]
        jae .out
        mov r10, rdx
        and r10d, 0x1FF                 ; y0
        mov r11, rdx
        shr r11, 9
        and r11d, 0x1FF                 ; y1
        cmp r11, [rdi + 8]
        jbe .y1
        mov r11, [rdi + 8]
.y1:
        cmp r10, r11
        jae .out
        mov r12, rdx
        shr r12, 18
        and r12d, 0xFFFFF
        sub r12, 0x80000                ; the direction: x
        mov r13, rdx
        shr r13, 38
        and r13d, 0xFFFFF
        sub r13, 0x80000                ; y
        mov rbx, [rdi]
        mov rax, r10
        imul rax, rbx
        add rax, rsi
        lea r14, [rdi + rax * 4 + 16]   ; the first dot
        mov [rel ninux_flat_stride], rbx
        shl qword [rel ninux_flat_stride], 2
        mov rax, rbx                    ; the focus: half the width
        shr rax, 1
        mov [rel ninux_flat_hw], rax
        mov rax, [rdi + 8]
        shr rax, 1
        mov [rel ninux_flat_hh], rax
        mov [rel ninux_flat_y1], r11
        mov rax, r9
        movzx edx, ax
        sub rdx, 32768
        mov [rel ninux_flat_px], rdx
        mov rdx, r9
        shr rdx, 16
        movzx edx, dx
        sub rdx, 32768
        mov [rel ninux_flat_py], rdx
        mov rdx, r9
        shr rdx, 32
        movzx edx, dx
        sub rdx, 32768
        mov r15, rdx                    ; the height of the eye over the plane
        shr r9, 48
        and r9d, 0xFF                   ; the lighting
.row:
        cmp r10, [rel ninux_flat_y1]
        jae .out
        mov rbp, r10                    ; 2 (y - the middle) + 1
        sub rbp, [rel ninux_flat_hh]
        shl rbp, 1
        inc rbp
        mov rax, r15                    ; z (16.16) = height x 2 x focus / that
        imul rax, [rel ninux_flat_hw]
        shl rax, 17
        cqo
        idiv rbp
        test rax, rax
        jle .skip
        mov rbp, rax                    ; z
        mov rax, r12
        imul rax, rbp
        sar rax, 32
        add rax, [rel ninux_flat_px]
        and eax, 63
        mov rsi, rax                    ; the flat's column
        mov rax, r13
        imul rax, rbp
        sar rax, 32
        add rax, [rel ninux_flat_py]
        neg rax
        and eax, 63
        shl eax, 6
        add rsi, rax
        movzx esi, byte [rcx + rsi]     ; its dot
        mov rax, rbp                    ; darker farther: a lighting per 160 of distance
        shr rax, 16
        xor edx, edx
        mov ebx, 160
        div rbx
        add rax, r9
        cmp rax, 31
        jbe .lit
        mov eax, 31
.lit:
        shl rax, 10
        add rax, r8
        mov eax, [rax + rsi * 4]
        mov [r14], eax
.skip:
        add r14, [rel ninux_flat_stride]
        inc r10
        jmp .row
.out:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
sys_picture_strip:                      ; (picture, x, y0, y1, colour): the dots y0 .. y1 - 1 of column x
        cmp rsi, [rdi]
        jae ninux_picture_out
        test rdx, rdx
        jns ninux_picture_top
        xor edx, edx
ninux_picture_top:
        mov rax, [rdi + 8]
        cmp rcx, rax
        jle ninux_picture_bottom
        mov rcx, rax
ninux_picture_bottom:
        cmp rdx, rcx
        jge ninux_picture_out
        mov rax, [rdi]
        mov r9, rdx
        imul r9, rax
        add r9, rsi
        lea r9, [rdi + r9 * 4 + 16]
        shl rax, 2
        sub rcx, rdx
ninux_picture_next:
        mov [r9], r8d
        add r9, rax
        dec rcx
        jnz ninux_picture_next
ninux_picture_out:
        ret
sys_picture_dot:                        ; (picture, x, y, colour)
        cmp rsi, [rdi]
        jae ninux_picture_out
        cmp rdx, [rdi + 8]
        jae ninux_picture_out
        imul rdx, [rdi]
        add rdx, rsi
        mov [rdi + rdx * 4 + 16], ecx
        ret
sys_picture_fill:                       ; (picture, colour): every dot
        mov rcx, [rdi]
        imul rcx, [rdi + 8]
        mov eax, esi
        lea rdi, [rdi + 16]
        rep stosd
        ret
; v3.4.59 (T126, the meter): a column of values going evenly from v0 at y0 towards v1 at y1 (the dots y0 .. y1 - 1 of
; column x) - a face's depth along the column, not one depth for the whole face; and one dot read back.
sys_picture_ramp:                       ; (picture, x, y0, y1, v0, v1)
        cmp rsi, [rdi]
        jae .out
        mov r10, rcx
        sub r10, rdx                    ; how many dots
        jle .out
        push rbx
        mov r11, rdx                    ; y0
        mov rax, r9
        sub rax, r8
        sal rax, 16
        cqo
        idiv r10
        mov rbx, rax                    ; the step a dot, 16 bits after the point
        sal r8, 16                      ; the value, 16 bits after the point
        mov rdx, r11
        test rdx, rdx
        jns .top
        mov rax, rdx                    ; above the picture: the value moved on to row 0
        neg rax
        imul rax, rbx
        add r8, rax
        xor edx, edx
.top:
        mov rax, [rdi + 8]
        cmp rcx, rax
        jle .bottom
        mov rcx, rax
.bottom:
        cmp rdx, rcx
        jge .done
        mov rax, [rdi]
        mov r9, rdx
        imul r9, rax
        add r9, rsi
        lea r9, [rdi + r9 * 4 + 16]
        shl rax, 2
        sub rcx, rdx
.next:
        mov r10, r8
        sar r10, 16
        mov [r9], r10d
        add r9, rax
        add r8, rbx
        dec rcx
        jnz .next
.done:
        pop rbx
.out:
        ret
sys_picture_at:                         ; (picture, x, y) -> the dot (signed 32 bits: a depth may be -1); outside: 0
        cmp rsi, [rdi]
        jae .out
        cmp rdx, [rdi + 8]
        jae .out
        imul rdx, [rdi]
        add rdx, rsi
        movsxd rax, dword [rdi + rdx * 4 + 16]
        ret
.out:
        xor eax, eax
        ret
; v3.4.80 (T206 a, the sky): rows y0 .. y1 - 1 of a picture, each one colour, going evenly from c0 (row y0) to c1 (row
; y1); rows above the picture skipped, their place in the run kept - a sky's colour from high up to the horizon.
sys_picture_rows:                       ; (picture, y0, y1, c0, c1)
        push rbx
        push r12
        push r13
        push r14
        push r15
        mov r12, rdi                    ; the picture
        mov r13, rsi                    ; y0
        mov r14, rdx                    ; y1
        mov r15, rcx                    ; c0
        mov rbx, r8                     ; c1
        mov r10, r14
        sub r10, r13                    ; how many rows in the run
        jle .done
        mov rax, [r12 + 8]
        cmp r14, rax
        jle .end_ok
        mov r14, rax
.end_ok:
        mov r11, r13
        test r11, r11
        jns .row
        xor r11d, r11d
.row:
        cmp r11, r14
        jge .done
        mov rax, r11
        sub rax, r13
        shl rax, 8
        cqo
        idiv r10
        mov r9, rax                     ; how far along, 256 = all c1
        xor r8d, r8d                    ; the row's colour
        mov ecx, 16
.chan:
        mov rax, r15
        shr rax, cl
        and eax, 255
        mov rdx, rbx
        shr rdx, cl
        and edx, 255
        sub rdx, rax
        imul rdx, r9
        sar rdx, 8
        add rax, rdx
        shl rax, cl
        or r8, rax
        sub ecx, 8
        jns .chan
        mov rdx, [r12]
        mov rax, r11
        imul rax, rdx
        lea rdi, [r12 + rax * 4 + 16]
        mov rcx, rdx
        mov eax, r8d
        rep stosd
        inc r11
        jmp .row
.done:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbx
        ret
; v3.4.80 (T206 a, the camera's work after the picture - UE post-process, U Volume): (picture, bloom, settings).
; settings: a picture 776 wide - cells 0 .. 767 what a red, green, blue 0 .. 255 becomes (exposure and the tone curve,
; worked out by the program), 768 how strong the bloom (256 = 1), 769 from what brightness a dot glows, 770 (written
; back) the picture's mean brightness, 771 the bloom on (1) or off, 772 256 * 255 / (255 - 769).
; bloom: a picture a quarter as wide, 2 * (a quarter as tall) + 2 rows - the bright dots there, blurred (twice across,
; twice down: 1 2 2 2 1 / 8), then laid back over the picture, eased between its dots.
sys_picture_post:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 120
        mov [rsp], rdi                  ; the picture
        lea rax, [rsi + 16]
        mov [rsp + 8], rax              ; the bloom's dots
        lea rax, [rdx + 16]
        mov [rsp + 16], rax             ; the settings
        mov rax, [rdi]
        mov [rsp + 24], rax             ; wide
        mov rax, [rdi + 8]
        mov [rsp + 32], rax             ; tall
        mov rax, [rsi]
        mov [rsp + 40], rax             ; the bloom: wide
        mov rcx, rax
        shl rcx, 2
        cmp rcx, [rsp + 24]
        ja .out
        test rax, rax
        jz .out
        mov rax, [rsi + 8]
        sub rax, 2
        sar rax, 1
        mov [rsp + 48], rax             ; the bloom: tall
        jle .out
        mov rcx, rax
        shl rcx, 2
        cmp rcx, [rsp + 32]
        ja .out
        cmp qword [rdx], 776
        jb .out
        mov r15, [rsp + 16]
        movsxd rax, dword [r15 + 768 * 4]
        mov [rsp + 72], rax             ; how strong
        movsxd rax, dword [r15 + 769 * 4]
        mov [rsp + 56], rax             ; from what brightness
        movsxd rax, dword [r15 + 771 * 4]
        mov [rsp + 80], rax             ; the bloom on
        movsxd rax, dword [r15 + 772 * 4]
        mov [rsp + 64], rax             ; 256 * 255 / (255 - from)
        mov qword [rsp + 88], 0         ; the brightness, added up
        mov rax, [rsp + 48]
        imul rax, [rsp + 40]
        shl rax, 3
        add rax, [rsp + 8]
        mov [rsp + 96], rax             ; two rows after the blur's two halves: a row eased down (red-blue, green)
; 1. a dot of every 4 x 4: its brightness counted, kept in the bloom by how much over the line it is
        xor r12d, r12d
.dj:
        cmp r12, [rsp + 48]
        jge .d_end
        xor r13d, r13d
.di:
        cmp r13, [rsp + 40]
        jge .dj_next
        mov rax, r12
        shl rax, 2
        add rax, 2
        imul rax, [rsp + 24]
        mov rcx, r13
        shl rcx, 2
        add rcx, 2
        add rax, rcx
        mov rdi, [rsp]
        mov ebx, [rdi + rax * 4 + 16]
        mov eax, ebx
        shr eax, 16
        and eax, 255
        imul r8, rax, 77
        mov eax, ebx
        shr eax, 8
        and eax, 255
        imul rax, rax, 150
        add r8, rax
        mov eax, ebx
        and eax, 255
        imul rax, rax, 29
        add r8, rax
        shr r8, 8                       ; its brightness 0 .. 255, as lit (for the exposure)
        add [rsp + 88], r8
        mov eax, ebx                    ; and as it will be shown (through the tone): what glows
        shr eax, 16
        and eax, 255
        mov ecx, [r15 + rax * 4]
        shl ecx, 16
        mov eax, ebx
        shr eax, 8
        and eax, 255
        mov eax, [r15 + rax * 4 + 1024]
        shl eax, 8
        or ecx, eax
        mov eax, ebx
        and eax, 255
        or ecx, [r15 + rax * 4 + 2048]
        mov ebx, ecx
        mov eax, ebx
        shr eax, 16
        imul r8, rax, 77
        mov eax, ebx
        shr eax, 8
        and eax, 255
        imul rax, rax, 150
        add r8, rax
        mov eax, ebx
        and eax, 255
        imul rax, rax, 29
        add r8, rax
        shr r8, 8
        sub r8, [rsp + 56]
        jle .dark
        imul r8, [rsp + 64]
        shr r8, 8
        cmp r8, 255
        jle .bright
        mov r8d, 255
.bright:
        mov eax, ebx
        and eax, 0xFF00FF
        imul rax, r8
        shr rax, 8
        and eax, 0xFF00FF
        mov ecx, ebx
        and ecx, 0xFF00
        imul rcx, r8
        shr rcx, 8
        and ecx, 0xFF00
        or eax, ecx
        jmp .store
.dark:
        xor eax, eax
.store:
        mov rcx, r12
        imul rcx, [rsp + 40]
        add rcx, r13
        mov rdi, [rsp + 8]
        mov [rdi + rcx * 4], eax
        inc r13
        jmp .di
.dj_next:
        inc r12
        jmp .dj
.d_end:
        mov rax, [rsp + 88]
        mov rcx, [rsp + 40]
        imul rcx, [rsp + 48]
        xor edx, edx
        div rcx
        mov [r15 + 770 * 4], eax        ; the mean brightness, for the program's exposure
        cmp qword [rsp + 80], 0
        je .apply
; 2. the bright dots blurred: across (the upper half into the lower), down (the lower into the upper), twice
        mov qword [rsp + 104], 2
.pass:
        xor r12d, r12d
.hrow:
        cmp r12, [rsp + 48]
        jge .vcols
        mov rax, r12
        imul rax, [rsp + 40]
        shl rax, 2
        mov rsi, [rsp + 8]
        add rsi, rax
        mov rax, [rsp + 48]
        imul rax, [rsp + 40]
        shl rax, 2
        lea rdi, [rsi + rax]
        mov rdx, [rsp + 40]
        mov ecx, 4
        call ninux_blur_line
        inc r12
        jmp .hrow
.vcols:
        xor r12d, r12d
.vcol:
        cmp r12, [rsp + 40]
        jge .pass_end
        mov rdi, [rsp + 8]
        lea rdi, [rdi + r12 * 4]
        mov rax, [rsp + 48]
        imul rax, [rsp + 40]
        shl rax, 2
        lea rsi, [rdi + rax]
        mov rdx, [rsp + 48]
        mov rcx, [rsp + 40]
        shl rcx, 2
        call ninux_blur_line
        inc r12
        jmp .vcol
.pass_end:
        dec qword [rsp + 104]
        jnz .pass
; 3. every dot through the tone (the settings' 0 .. 767), the bloom added - eased between its dots
.apply:
        mov r15, [rsp + 16]
        xor r12d, r12d
.py:
        cmp r12, [rsp + 32]
        jge .out
        cmp qword [rsp + 80], 0
        je .row_tone
        mov rax, r12
        sub rax, 2
        xor ecx, ecx
        test rax, rax
        jns .ty
        xor eax, eax
        jmp .tyd
.ty:
        mov rcx, rax
        and ecx, 3
        shr rax, 2
.tyd:
        mov rdx, [rsp + 48]
        dec rdx
        cmp rax, rdx
        jl .tyok
        mov rax, rdx
        xor ecx, ecx
.tyok:
        mov r8, rax
        imul r8, [rsp + 40]
        shl r8, 2
        add r8, [rsp + 8]               ; the bloom's row above
        mov r9, [rsp + 40]
        shl r9, 2
        add r9, r8                      ; and below (read only when between them)
        mov r10d, 4
        sub r10, rcx
        mov rdi, [rsp + 96]
        mov rsi, [rsp + 40]
        shl rsi, 2
        add rsi, rdi
        xor r13d, r13d
.vi:
        cmp r13, [rsp + 40]
        jge .row_tone
        mov eax, [r8 + r13 * 4]
        mov r11d, eax
        and r11d, 0xFF00FF
        imul r11, r10
        and eax, 0xFF00
        imul rax, r10
        test rcx, rcx
        jz .vone
        mov edx, [r9 + r13 * 4]
        mov ebx, edx
        and ebx, 0xFF00FF
        imul rbx, rcx
        add r11, rbx
        and edx, 0xFF00
        imul rdx, rcx
        add rax, rdx
.vone:
        mov [rdi + r13 * 4], r11d
        mov [rsi + r13 * 4], eax
        inc r13
        jmp .vi
.row_tone:
        mov rax, r12
        imul rax, [rsp + 24]
        mov rdi, [rsp]
        lea r14, [rdi + rax * 4 + 16]
        xor r13d, r13d
.px:
        cmp r13, [rsp + 24]
        jge .py_next
        xor ebx, ebx                    ; the bloom here: red-blue
        xor ebp, ebp                    ; green
        cmp qword [rsp + 80], 0
        je .nob
        mov rax, r13
        sub rax, 2
        xor ecx, ecx
        test rax, rax
        jns .tx
        xor eax, eax
        jmp .txd
.tx:
        mov rcx, rax
        and ecx, 3
        shr rax, 2
.txd:
        mov rdx, [rsp + 40]
        dec rdx
        cmp rax, rdx
        jl .txok
        mov rax, rdx
        xor ecx, ecx
.txok:
        mov rdi, [rsp + 96]
        mov rsi, [rsp + 40]
        shl rsi, 2
        add rsi, rdi
        mov r10d, 4
        sub r10, rcx
        mov ebx, [rdi + rax * 4]
        imul rbx, r10
        mov ebp, [rsi + rax * 4]
        imul rbp, r10
        test rcx, rcx
        jz .hone
        mov edx, [rdi + rax * 4 + 4]
        imul rdx, rcx
        add rbx, rdx
        mov edx, [rsi + rax * 4 + 4]
        imul rdx, rcx
        add rbp, rdx
.hone:
        shr rbx, 4
        and ebx, 0xFF00FF
        shr rbp, 4
        and ebp, 0xFF00
        imul rbx, [rsp + 72]
        shr rbx, 8
        and ebx, 0xFF00FF
        imul rbp, [rsp + 72]
        shr rbp, 8
        and ebp, 0xFF00
.nob:
        mov eax, [r14 + r13 * 4]
        mov ecx, eax
        shr ecx, 16
        and ecx, 255
        mov r8d, [r15 + rcx * 4]
        mov edx, ebx
        shr edx, 16
        add r8d, edx
        cmp r8d, 255
        jle .r1
        mov r8d, 255
.r1:
        mov ecx, eax
        shr ecx, 8
        and ecx, 255
        mov r9d, [r15 + rcx * 4 + 1024]
        mov edx, ebp
        shr edx, 8
        add r9d, edx
        cmp r9d, 255
        jle .g1
        mov r9d, 255
.g1:
        mov ecx, eax
        and ecx, 255
        mov r10d, [r15 + rcx * 4 + 2048]
        mov edx, ebx
        and edx, 255
        add r10d, edx
        cmp r10d, 255
        jle .b1
        mov r10d, 255
.b1:
        shl r8d, 16
        shl r9d, 8
        or r8d, r9d
        or r8d, r10d
        mov [r14 + r13 * 4], r8d
        inc r13
        jmp .px
.py_next:
        inc r12
        jmp .py
.out:
        add rsp, 120
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
ninux_blur_line:                        ; rsi the line's first dot, rdi where it goes, rdx how many, rcx the step (bytes)
        push rbx                        ; 1 2 2 2 1 / 8, the ends held
        push r12
        push r13
        push r14
        xor r12d, r12d
.k:
        cmp r12, rdx
        jge .out
        xor r13d, r13d
        xor r14d, r14d
        mov rbx, -2
.tap:
        lea rax, [r12 + rbx]
        test rax, rax
        jns .lo
        xor eax, eax
.lo:
        cmp rax, rdx
        jl .hi
        lea rax, [rdx - 1]
.hi:
        imul rax, rcx
        mov eax, [rsi + rax]
        mov r8d, eax
        and r8d, 0xFF00FF
        and eax, 0xFF00
        cmp rbx, -2
        je .one
        cmp rbx, 2
        je .one
        add r8, r8
        add rax, rax
.one:
        add r13, r8
        add r14, rax
        inc rbx
        cmp rbx, 2
        jle .tap
        shr r13, 3
        and r13d, 0xFF00FF
        shr r14, 3
        and r14d, 0xFF00
        or r13d, r14d
        mov rax, r12
        imul rax, rcx
        mov [rdi + rax], r13d
        inc r12
        jmp .k
.out:
        pop r14
        pop r13
        pop r12
        pop rbx
        ret
; v3.4.66 (T126, Photon): a company of the photons lit in one call - (points, boxes, c, n, lit). points: a picture 12
; (or more) wide, a row a photon: x, y, z, shown, base, nx, ny, nz, light, T, W, rule. Every fourth from c (of n) gets
; its light: 1024 with no lighting or no face; else 330 in the shade, 330 + 700 (n . L) where the sun reaches it - a
; ray to the sun tried against every box (slabs, as the program's _shadowed did). A photon with no rule shows its base
; in that light; one with a rule is left to the program (its levels). boxes: a picture 8 wide - row 0: the sun's L x,
; y, z (1024 = 1), how many boxes; then a box a row: middle x, y, z, cos, sin (1024 = 1), half sizes x, y, z.
sys_picture_light:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 280
        mov rbp, rsp
        lea rax, [rdi + 16]
        mov [rbp], rax                  ; the photons' rows
        mov rax, [rdi]
        shl rax, 2
        mov [rbp + 8], rax              ; a row of them
        cmp rax, 48
        jb .done
        mov [rbp + 16], r8              ; lighting on
        mov rax, [rdi + 8]
        cmp rcx, rax
        jbe .count
        mov rcx, rax
.count:
        mov [rbp + 24], rcx             ; how many
        mov rax, [rsi]
        shl rax, 2
        mov [rbp + 32], rax             ; a row of the boxes
        cmp rax, 32
        jb .done
        lea rax, [rsi + 16]
        mov [rbp + 112], rax
        movsxd rax, dword [rsi + 28]    ; how many boxes
        mov rcx, [rsi + 8]
        dec rcx
        cmp rax, rcx
        jle .boxes
        mov rax, rcx
.boxes:
        mov [rbp + 40], rax
        movsxd rax, dword [rsi + 16]
        mov [rbp + 232], rax            ; L, the sun
        movsxd rax, dword [rsi + 20]
        mov [rbp + 240], rax
        movsxd rax, dword [rsi + 24]
        mov [rbp + 248], rax
        mov qword [rbp + 160], 0        ; v3.4.81: the soft light (a 6th: a picture, or 0) - rays to the sun, rays around
        mov qword [rbp + 168], 1        ; how many rays to the sun
        mov qword [rbp + 176], 0        ; how many rays around (ambient occlusion)
        mov qword [rbp + 200], 0        ; how far apart the sun's rays go (1024 = 1)
        test r9, r9
        jz .soft_none
        movsxd rax, dword [r9 + 16]
        cmp rax, 1
        jl .soft_none
        cmp rax, 8
        jle .soft_k
        mov eax, 8
.soft_k:
        mov [rbp + 168], rax
        movsxd rcx, dword [r9 + 20]
        test rcx, rcx
        jns .soft_m
        xor ecx, ecx
.soft_m:
        cmp rcx, 16
        jle .soft_m2
        mov ecx, 16
.soft_m2:
        mov [rbp + 176], rcx
        add rax, rcx
        lea rax, [rax + rax * 2 + 8]
        cmp rax, [r9]
        ja .soft_off
        lea rax, [r9 + 16]
        mov [rbp + 160], rax
        movsxd rax, dword [r9 + 24]
        mov [rbp + 184], rax            ; how far a ray around reaches
        movsxd rax, dword [r9 + 28]
        mov [rbp + 192], rax            ; how much a ray around that meets a box takes (256 = all)
        movsxd rax, dword [r9 + 32]
        mov [rbp + 200], rax
        jmp .soft_none
.soft_off:
        mov qword [rbp + 168], 1
        mov qword [rbp + 176], 0
.soft_none:
        mov r12, rdx                    ; the company
.photon:
        cmp r12, [rbp + 24]
        jae .done
        mov rbx, r12
        imul rbx, [rbp + 8]
        add rbx, [rbp]
        mov r13d, 1024                  ; b
        mov qword [rbp + 136], 0        ; v3.4.72: whose (a 13th of the row: the object's number + 1; 0 nobody's)
        cmp qword [rbp + 8], 52
        jb .whose
        movsxd rax, dword [rbx + 48]
        mov [rbp + 136], rax
.whose:
        cmp qword [rbp + 16], 0
        je .store
        mov eax, [rbx + 20]
        or eax, [rbx + 24]
        or eax, [rbx + 28]
        jz .store
        movsxd rax, dword [rbx]
        mov [rbp + 72], rax
        movsxd rax, dword [rbx + 4]
        mov [rbp + 80], rax
        movsxd rax, dword [rbx + 8]
        mov [rbp + 88], rax
        mov qword [rbp + 208], 330      ; the light of the sky, all around
        cmp qword [rbp + 176], 0
        je .sun
        mov qword [rbp + 216], 0        ; v3.4.81: ambient occlusion - short rays around the face: how many tried,
        mov qword [rbp + 264], 0        ; how many met a box
        mov qword [rbp + 256], 0
        mov rax, [rbp + 184]
        mov [rbp + 144], rax
        mov qword [rbp + 152], 0
.ao:
        mov rax, [rbp + 256]
        cmp rax, [rbp + 176]
        jge .ao_end
        add rax, [rbp + 168]
        imul rax, 12
        add rax, [rbp + 160]
        movsxd rcx, dword [rax + 32]
        mov [rbp + 48], rcx
        movsxd rcx, dword [rax + 36]
        mov [rbp + 56], rcx
        movsxd rcx, dword [rax + 40]
        mov [rbp + 64], rcx
        movsxd rax, dword [rbx + 20]
        imul rax, [rbp + 48]
        movsxd rcx, dword [rbx + 24]
        imul rcx, [rbp + 56]
        add rax, rcx
        movsxd rcx, dword [rbx + 28]
        imul rcx, [rbp + 64]
        add rax, rcx
        sar rax, 10
        cmp rax, 400                    ; only the rays out of the face
        jl .ao_next
        inc qword [rbp + 216]
        call .cast
        add [rbp + 264], rax
.ao_next:
        inc qword [rbp + 256]
        jmp .ao
.ao_end:
        mov rcx, [rbp + 216]
        test rcx, rcx
        jz .sun
        mov rax, [rbp + 264]
        imul rax, [rbp + 192]
        imul rax, 330
        shl rcx, 8
        cqo
        idiv rcx
        mov rdx, 330
        sub rdx, rax
        mov [rbp + 208], rdx
.sun:
        mov r13, [rbp + 208]            ; in the shade: the sky's light only
        movsxd rax, dword [rbx + 20]
        imul rax, [rbp + 232]
        movsxd rcx, dword [rbx + 24]
        imul rcx, [rbp + 240]
        add rax, rcx
        movsxd rcx, dword [rbx + 28]
        imul rcx, [rbp + 248]
        add rax, rcx
        sar rax, 10
        test rax, rax
        jle .store                      ; turned from the sun
        mov r14, rax                    ; n . L
        mov qword [rbp + 144], 1000000000
        mov rax, [rbp + 200]
        mov [rbp + 152], rax
        mov qword [rbp + 264], 0        ; how many rays to the sun met a box
        mov qword [rbp + 256], 0
.sr:
        mov rax, [rbp + 256]
        cmp rax, [rbp + 168]
        jge .sr_end
        cmp qword [rbp + 160], 0
        jne .sr_dir
        mov rcx, [rbp + 232]
        mov [rbp + 48], rcx
        mov rcx, [rbp + 240]
        mov [rbp + 56], rcx
        mov rcx, [rbp + 248]
        mov [rbp + 64], rcx
        jmp .sr_cast
.sr_dir:
        imul rax, 12
        add rax, [rbp + 160]
        movsxd rcx, dword [rax + 32]
        mov [rbp + 48], rcx
        movsxd rcx, dword [rax + 36]
        mov [rbp + 56], rcx
        movsxd rcx, dword [rax + 40]
        mov [rbp + 64], rcx
.sr_cast:
        call .cast
        add [rbp + 264], rax
        inc qword [rbp + 256]
        jmp .sr
.sr_end:
        mov rax, r14                    ; the sun's part by how many of its rays got through: a soft edge
        imul rax, 700
        sar rax, 10
        mov rcx, [rbp + 168]
        sub rcx, [rbp + 264]
        imul rax, rcx
        cqo
        idiv qword [rbp + 168]
        add rax, [rbp + 208]
        mov r13, rax
.store:
        mov [rbx + 32], r13d            ; the light it gets
        cmp dword [rbx + 44], 0
        jne .next                       ; a rule: its levels are the program's
        mov r8d, [rbx + 16]             ; the base in that light
        xor r10d, r10d                  ; v3.4.82: and in the light bounced to it (baked: picture_bake), each colour
        cmp qword [rbp + 8], 68         ; of light its own
        jb .no_bounce
        mov r10d, [rbx + 64]
.no_bounce:
        xor r9d, r9d
        mov ecx, 16
.channel:
        mov r11d, r10d
        shr r11d, cl
        and r11d, 255
        shl r11, 2
        add r11, r13
        mov eax, r8d
        shr eax, cl
        and eax, 255
        imul rax, r11
        shr rax, 10
        cmp eax, 255
        jbe .channel_ok
        mov eax, 255
.channel_ok:
        shl eax, cl
        or r9d, eax
        sub ecx, 8
        jns .channel
        mov [rbx + 12], r9d
.next:
        add r12, 4
        jmp .photon
.done:
        add rsp, 280
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
; v3.4.81: a ray from the point (72, 80, 88) along D (48, 56, 64), as far as [144]: 1 if a box is in its way. A box
; whose sphere (a 10th of its row: the radius) is far from the ray is not tried - far: more than the radius and the
; spread ([152], 1024 = 1, the sun's rays apart) of the way to it.
.cast:
        mov r15d, 1
.c_box:
        cmp r15, [rbp + 40]
        jg .c_none
        mov rdi, r15
        imul rdi, [rbp + 32]
        add rdi, [rbp + 112]
        mov qword [rbp + 96], -1000000000
        mov qword [rbp + 104], 1000000000
        cmp qword [rbp + 32], 36        ; v3.4.72: a box of a model (a 9th of its row: whose) throws no shadow on
        jb .c_any                       ; the model's own photons
        movsxd rax, dword [rdi + 32]
        test rax, rax
        jz .c_any
        cmp rax, [rbp + 136]
        je .c_next
.c_any:
        cmp qword [rbp + 32], 40
        jb .c_test
        movsxd rsi, dword [rdi]
        sub rsi, [rbp + 72]
        movsxd rcx, dword [rdi + 4]
        sub rcx, [rbp + 80]
        movsxd rdx, dword [rdi + 8]
        sub rdx, [rbp + 88]
        mov r8, rsi
        imul r8, rsi
        mov r9, rcx
        imul r9, rcx
        add r8, r9
        mov r9, rdx
        imul r9, rdx
        add r8, r9                      ; how far the box's middle, squared
        imul rsi, [rbp + 48]
        imul rcx, [rbp + 56]
        imul rdx, [rbp + 64]
        add rsi, rcx
        add rsi, rdx
        sar rsi, 10                     ; how far along the ray
        movsxd r11, dword [rdi + 36]    ; the radius
        mov rax, r11
        neg rax
        cmp rsi, rax
        jl .c_next                      ; behind
        mov rax, [rbp + 144]
        add rax, r11
        cmp rsi, rax
        jg .c_next                      ; beyond the reach
        mov r9, rsi
        imul r9, rsi
        sub r8, r9                      ; how far from the ray, squared
        lea rax, [r11 + 4]
        test rsi, rsi
        jle .c_m
        mov r9, rsi
        imul r9, [rbp + 152]
        sar r9, 10
        add rax, r9
.c_m:
        imul rax, rax
        cmp r8, rax
        jg .c_next
.c_test:
        movsxd rax, dword [rdi]
        mov rcx, [rbp + 72]
        sub rcx, rax
        mov [rbp + 120], rcx            ; dx
        movsxd rax, dword [rdi + 8]
        mov rcx, [rbp + 88]
        sub rcx, rax
        mov [rbp + 128], rcx            ; dz
        mov rax, [rbp + 120]            ; across: (dx cos + dz sin), (Dx cos + Dz sin)
        movsxd rcx, dword [rdi + 12]
        imul rax, rcx
        mov rdx, [rbp + 128]
        movsxd rcx, dword [rdi + 16]
        imul rdx, rcx
        add rax, rdx
        sar rax, 10
        mov rsi, rax
        mov rcx, [rbp + 48]
        movsxd rdx, dword [rdi + 12]
        imul rcx, rdx
        mov rdx, [rbp + 64]
        movsxd r8, dword [rdi + 16]
        imul rdx, r8
        add rcx, rdx
        sar rcx, 10
        mov rax, rsi
        movsxd r11, dword [rdi + 20]
        call .slab
        mov rax, [rbp + 80]             ; up
        movsxd rcx, dword [rdi + 4]
        sub rax, rcx
        mov rcx, [rbp + 56]
        movsxd r11, dword [rdi + 24]
        call .slab
        mov rax, [rbp + 128]            ; along: (dz cos - dx sin), (Dz cos - Dx sin)
        movsxd rcx, dword [rdi + 12]
        imul rax, rcx
        mov rdx, [rbp + 120]
        movsxd rcx, dword [rdi + 16]
        imul rdx, rcx
        sub rax, rdx
        sar rax, 10
        mov rsi, rax
        mov rcx, [rbp + 64]
        movsxd rdx, dword [rdi + 12]
        imul rcx, rdx
        mov rdx, [rbp + 48]
        movsxd r8, dword [rdi + 16]
        imul rdx, r8
        sub rcx, rdx
        sar rcx, 10
        mov rax, rsi
        movsxd r11, dword [rdi + 28]
        call .slab
        mov rax, [rbp + 96]
        cmp rax, [rbp + 104]
        jg .c_next
        cmp qword [rbp + 104], 3
        jle .c_next
        cmp rax, [rbp + 144]
        jg .c_next                      ; it meets the box only past its reach
        mov eax, 1
        ret
.c_next:
        inc r15
        jmp .c_box
.c_none:
        xor eax, eax
        ret
.slab:                                  ; (rax p, rcx d, r11 half size): where the ray is between a pair of sides
        test rcx, rcx
        jnz .slab_d
        mov r8, r11
        neg r8
        cmp rax, r8
        jl .slab_empty
        cmp rax, r11
        jg .slab_empty
        ret
.slab_empty:
        mov qword [rbp + 96], 1
        mov qword [rbp + 104], 0
        ret
.slab_d:
        mov r9, rax
        mov rax, r11
        neg rax
        sub rax, r9
        sal rax, 10
        cqo
        idiv rcx
        mov r8, rax                     ; t1
        mov rax, r11
        sub rax, r9
        sal rax, 10
        cqo
        idiv rcx                        ; t2
        cmp r8, rax
        jle .slab_order
        xchg r8, rax
.slab_order:
        cmp r8, [rbp + 96]
        jle .slab_lo
        mov [rbp + 96], r8
.slab_lo:
        cmp rax, [rbp + 104]
        jge .slab_hi
        mov [rbp + 104], rax
.slab_hi:
        ret
; v3.4.82 (T206 d, item 10 - baked light, our photon map): the light bounced once, baked into the photons -
; (points, c, n, st). For every photon c, c + S, c + 2S ... (one slice of S): every E-th photon in reach (and their
; faces turned to each other) gives it its shown colour as light, by how it sees it (cos . cos . area / pi d^2): a red
; wall reddens the floor by it. Kept in the 17th of the row (red, green, blue of light / 4); picture_light and
; picture_live add it. st: S slices, R reach, K how strong (256 = 1), A a photon's area, E every E-th, D the least
; distance counted.
sys_picture_bake:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 120
        mov rbp, rsp
        lea rax, [rdi + 16]
        mov [rbp], rax                  ; the photons' rows
        mov rax, [rdi]
        shl rax, 2
        mov [rbp + 8], rax              ; a row
        cmp rax, 68
        jb .done
        mov rax, [rdi + 8]
        cmp rdx, rax
        jbe .cnt
        mov rdx, rax
.cnt:
        mov [rbp + 16], rdx             ; how many
        cmp qword [rcx], 6
        jb .done
        movsxd rax, dword [rcx + 16]
        cmp rax, 1
        jge .s_ok
        mov eax, 1
.s_ok:
        mov [rbp + 24], rax             ; S
        movsxd rax, dword [rcx + 20]
        mov [rbp + 32], rax             ; R
        imul rax, rax
        mov [rbp + 40], rax             ; R * R
        movsxd rax, dword [rcx + 24]
        mov [rbp + 48], rax             ; K
        movsxd rax, dword [rcx + 28]
        mov [rbp + 56], rax             ; A
        movsxd rax, dword [rcx + 32]
        cmp rax, 1
        jge .e_ok
        mov eax, 1
.e_ok:
        mov [rbp + 64], rax             ; E
        movsxd rax, dword [rcx + 36]
        imul rax, rax
        mov [rbp + 72], rax             ; D * D
        mov rax, [rbp + 56]
        imul rax, [rbp + 64]
        shl rax, 8
        xor edx, edx
        mov ecx, 3
        div rcx
        mov [rbp + 80], rax             ; A E 256 / pi
        mov r12, rsi                    ; the photon that gets the light
.recv:
        cmp r12, [rbp + 16]
        jae .done
        mov rbx, r12
        imul rbx, [rbp + 8]
        add rbx, [rbp]
        xor r13d, r13d                  ; red, green, blue gathered
        xor r14d, r14d
        xor r15d, r15d
        mov eax, [rbx + 20]
        or eax, [rbx + 24]
        or eax, [rbx + 28]
        jz .put
        xor esi, esi                    ; the photon that gives it
.emit:
        cmp rsi, [rbp + 16]
        jae .put
        cmp rsi, r12
        je .e_next
        mov rdi, rsi
        imul rdi, [rbp + 8]
        add rdi, [rbp]
        movsxd r8, dword [rdi]
        movsxd rax, dword [rbx]
        sub r8, rax
        mov rax, r8
        cqo
        xor rax, rdx
        sub rax, rdx
        cmp rax, [rbp + 32]
        jg .e_next
        movsxd r9, dword [rdi + 4]
        movsxd rax, dword [rbx + 4]
        sub r9, rax
        mov rax, r9
        cqo
        xor rax, rdx
        sub rax, rdx
        cmp rax, [rbp + 32]
        jg .e_next
        movsxd r10, dword [rdi + 8]
        movsxd rax, dword [rbx + 8]
        sub r10, rax
        mov rax, r10
        cqo
        xor rax, rdx
        sub rax, rdx
        cmp rax, [rbp + 32]
        jg .e_next
        mov r11, r8
        imul r11, r8
        mov rax, r9
        imul rax, r9
        add r11, rax
        mov rax, r10
        imul rax, r10
        add r11, rax                    ; d * d
        test r11, r11
        jz .e_next
        cmp r11, [rbp + 40]
        jg .e_next
        movsxd rax, dword [rbx + 20]    ; its face towards the giver
        imul rax, r8
        movsxd rcx, dword [rbx + 24]
        imul rcx, r9
        add rax, rcx
        movsxd rcx, dword [rbx + 28]
        imul rcx, r10
        add rax, rcx
        test rax, rax
        jle .e_next
        mov [rbp + 88], rax
        movsxd rax, dword [rdi + 20]    ; and the giver's towards it
        imul rax, r8
        movsxd rcx, dword [rdi + 24]
        imul rcx, r9
        add rax, rcx
        movsxd rcx, dword [rdi + 28]
        imul rcx, r10
        add rax, rcx
        neg rax
        jle .e_next
        imul rax, [rbp + 88]
        sar rax, 20                     ; cos . cos . d * d
        cmp r11, [rbp + 72]
        jge .dm
        mov r11, [rbp + 72]
.dm:
        imul rax, [rbp + 80]
        imul r11, r11
        cqo
        idiv r11                        ; how much of it comes (256 = all)
        test rax, rax
        jz .e_next
        mov ecx, [rdi + 12]
        mov edx, ecx
        shr edx, 16
        and edx, 255
        imul rdx, rax
        add r13, rdx
        mov edx, ecx
        shr edx, 8
        and edx, 255
        imul rdx, rax
        add r14, rdx
        mov edx, ecx
        and edx, 255
        imul rdx, rax
        add r15, rdx
.e_next:
        add rsi, [rbp + 64]
        jmp .emit
.put:
        xor r9d, r9d
        mov rax, r13
        imul rax, [rbp + 48]
        shr rax, 16
        cmp rax, 255
        jbe .p1
        mov eax, 255
.p1:
        shl eax, 16
        or r9d, eax
        mov rax, r14
        imul rax, [rbp + 48]
        shr rax, 16
        cmp rax, 255
        jbe .p2
        mov eax, 255
.p2:
        shl eax, 8
        or r9d, eax
        mov rax, r15
        imul rax, [rbp + 48]
        shr rax, 16
        cmp rax, 255
        jbe .p3
        mov eax, 255
.p3:
        or r9d, eax
        mov [rbx + 64], r9d
        add r12, [rbp + 24]
        jmp .recv
.done:
        add rsp, 120
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
; v3.4.83 (the carry-in): a text of hex letters, two a byte, written into a picture's own memory from byte `at` (its
; head of 16 bytes counted: a model's DATA as tools/obj_points.py makes it) - till a letter that is not hex, or the
; picture's end. -> how many bytes.
sys_picture_hex:                        ; (picture, text, at)
        mov r8, [rdi]
        imul r8, [rdi + 8]
        lea r8, [r8 * 4 + 16]           ; its size
        mov rcx, rdx
        xor eax, eax
.next:
        cmp rcx, r8
        jae .out
        movzx r9d, byte [rsi]
        sub r9d, '0'
        cmp r9d, 9
        jbe .h1
        movzx r9d, byte [rsi]
        sub r9d, 'a'
        cmp r9d, 5
        ja .out
        add r9d, 10
.h1:
        movzx r10d, byte [rsi + 1]
        sub r10d, '0'
        cmp r10d, 9
        jbe .h2
        movzx r10d, byte [rsi + 1]
        sub r10d, 'a'
        cmp r10d, 5
        ja .out
        add r10d, 10
.h2:
        shl r9d, 4
        or r9d, r10d
        mov [rdi + rcx], r9b
        inc rcx
        inc rax
        add rsi, 2
        jmp .next
.out:
        ret
; v3.4.70 (T126, Photon): the living photons' levels in one call - (points, lv, ops, st, nb). points: the photons
; (as picture_light's). lv: a picture 1 wide, the living photons' rows. ops: a row a rule - how many ops, the ops (op,
; a, b), how many trigger ops, the trigger's (its socket), how many live ops, live's (v3.4.73). st: time, seed, triggers so far, how many in lv, the
; company, colour only (the seed and the triggers written back). nb: the true neighbours (8 a living photon), or 0.
; Every fourth from the company: T moved on by the rule's ops (add, set, cycle, fold, shift, drop, when, spread, heat,
; ask, level L - v3.4.76: the ops after it move L: T, X, H or A; then the socket live on W), then what it shows: its base in its light through the colour ops (tint, glow, season, glint, variant) - word
; for word the program's _photon_live and _level. Colour only: every photon of lv whose row is of the company (j & 3),
; only its colour made again.
sys_picture_live:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 232
        mov rbp, rsp
        mov rax, [rdi]
        shl rax, 2
        mov [rbp + 8], rax              ; a row of the photons
        cmp rax, 48
        jb .done
        lea rax, [rdi + 16]
        mov [rbp], rax
        mov rax, [rdi + 8]
        mov [rbp + 176], rax            ; how many photons
        cmp qword [rcx], 6
        jb .done
        lea rax, [rcx + 16]
        mov [rbp + 64], rax
        movsxd rax, dword [rcx + 16]
        mov [rbp + 72], rax             ; the time
        movsxd rax, dword [rcx + 20]
        mov [rbp + 80], rax             ; the seed
        movsxd rax, dword [rcx + 24]
        mov [rbp + 104], rax            ; the triggers so far
        movsxd rax, dword [rcx + 28]
        mov [rbp + 16], rax             ; how many living
        movsxd rax, dword [rcx + 32]
        mov [rbp + 144], rax            ; the company
        movsxd rax, dword [rcx + 36]
        mov [rbp + 152], rax            ; colour only
        mov rax, [rsi]
        shl rax, 2
        mov [rbp + 32], rax             ; a row of lv
        test rax, rax
        jz .done
        lea rax, [rsi + 16]
        mov [rbp + 24], rax
        mov rax, [rsi + 8]
        cmp [rbp + 16], rax
        jle .lv_ok
        mov [rbp + 16], rax
.lv_ok:
        mov rax, [rdx]
        shl rax, 2
        mov [rbp + 48], rax             ; a row of the rules
        cmp rax, 8
        jb .done
        lea rax, [rdx + 16]
        mov [rbp + 40], rax
        mov rax, [rdx + 8]
        mov [rbp + 56], rax             ; how many rules
        mov qword [rbp + 88], 0
        test r8, r8
        jz .nb_none
        cmp qword [r8], 8
        jb .nb_none
        mov rax, [r8 + 8]
        cmp rax, [rbp + 16]
        jl .nb_none
        mov rax, [r8]
        shl rax, 2
        mov [rbp + 96], rax             ; a row of the neighbours
        lea rax, [r8 + 16]
        mov [rbp + 88], rax
.nb_none:
        mov r12, [rbp + 144]
        mov qword [rbp + 136], 4        ; every fourth
        cmp qword [rbp + 152], 0
        je .photon
        xor r12d, r12d
        mov qword [rbp + 136], 1        ; colour only: every one, its row tells its company
.photon:
        cmp r12, [rbp + 16]
        jge .store
        mov rax, r12
        imul rax, [rbp + 32]
        add rax, [rbp + 24]
        movsxd rax, dword [rax]         ; j
        test rax, rax
        js .next
        cmp rax, [rbp + 176]
        jge .next
        mov rbx, rax
        imul rbx, [rbp + 8]
        add rbx, [rbp]                  ; its row
        cmp qword [rbp + 152], 0
        je .live
        and rax, 3
        cmp rax, [rbp + 144]
        jne .next
        jmp .colour
.live:
        movsxd rax, dword [rbx + 44]    ; the rule
        test rax, rax
        jle .next
        cmp rax, [rbp + 56]
        jge .next
        imul rax, [rbp + 48]
        add rax, [rbp + 40]
        mov [rbp + 168], rax            ; its row of ops
        movsxd r13, dword [rbx + 36]    ; T
        mov [rbp + 112], r13            ; as it was
        movsxd rax, dword [rbx + 40]
        mov [rbp + 128], rax            ; W
        mov qword [rbp + 120], 0        ; fired
        mov qword [rbp + 216], 36       ; v3.4.76: the level the ops move - T first
        mov r14, [rbp + 168]
        movsxd r15, dword [r14]
        test r15, r15
        jle .ops_done
        mov rax, r15
        imul rax, 12
        add rax, 4
        cmp rax, [rbp + 48]
        ja .ops_done
        add r14, 4
.op:
        mov eax, [r14]
        movsxd rcx, dword [r14 + 4]     ; a
        movsxd rdx, dword [r14 + 8]     ; b
        cmp eax, 1
        jne .op_set
        add r13, rcx                    ; add a
        jmp .op_next
.op_set:
        cmp eax, 2
        jne .op_cycle
        mov r13, rcx                    ; set a
        jmp .op_next
.op_cycle:
        cmp eax, 3
        jne .op_fold
        mov rax, [rbp + 72]             ; cycle a m: (time a - W) & m
        imul rax, rcx
        sub rax, [rbp + 128]
        and rax, rdx
        mov r13, rax
        jmp .op_next
.op_fold:
        cmp eax, 4
        jne .op_shift
        cmp r13, rcx                    ; fold m: up to m and down again
        jle .op_next
        lea rax, [rcx + rcx + 1]
        sub rax, r13
        mov r13, rax
        jmp .op_next
.op_shift:
        cmp eax, 5
        jne .op_drop
        sar r13, cl                     ; shift s
        jmp .op_next
.op_drop:
        cmp eax, 6
        jne .op_when
        test rcx, rcx                   ; drop n v: once in n, T becomes v
        jle .op_next
        call .rand
        push rdx
        xor edx, edx
        div rcx
        mov rax, rdx
        pop rdx
        test rax, rax
        jnz .op_next
        mov r13, rdx
        jmp .op_next
.op_when:
        cmp eax, 7
        jne .op_spread
        mov qword [rbp + 120], 0        ; when v W: T crossing v upwards, W becomes W
        cmp [rbp + 112], rcx
        jge .op_next
        cmp r13, rcx
        jl .op_next
        mov [rbp + 128], rdx
        mov [rbx + 40], edx
        inc qword [rbp + 104]
        mov qword [rbp + 120], 1
        jmp .op_next
.op_spread:
        cmp eax, 13
        jne .op_heat
        cmp qword [rbp + 120], 1        ; spread a: when it fired, its true neighbours T + a
        jne .op_next
        call .spread
        jmp .op_next
.op_heat:
        cmp eax, 14
        jne .op_ask
        test r13, r13                   ; heat a: T grows once above 0
        jle .op_next
        cmp r13, 255
        jge .op_next
        add r13, rcx
        jmp .op_next
.op_ask:
        cmp eax, 16
        je .op_level
        cmp eax, 15
        jne .op_next
        cmp qword [rbp + 120], 1        ; ask: when it fired, the texture's socket trigger says the new W
        jne .op_next
        call .ask
        jmp .op_next
.op_level:                              ; v3.4.76: level L - the one moved so far kept, L's taken up
        call .keep
        lea rax, [rcx * 4]
        cmp rcx, 9
        je .op_level_ok
        cmp rcx, 13
        jb .op_next
        cmp rcx, 15
        ja .op_next
.op_level_ok:
        lea rdx, [rax + 4]
        cmp rdx, [rbp + 8]
        ja .op_next
        mov [rbp + 216], rax
        movsxd r13, dword [rbx + rax]
        mov [rbp + 112], r13            ; as it was: for when
.op_next:
        add r14, 12
        dec r15
        jnz .op
.ops_done:
        call .alive                     ; v3.4.73: the socket live, every step
        call .keep
.colour:
        cmp dword [rbx + 32], 0
        jl .next                        ; no light yet
        call .level
.next:
        add r12, [rbp + 136]
        jmp .photon
.store:
        mov rax, [rbp + 64]
        mov rcx, [rbp + 80]
        mov [rax + 4], ecx              ; the seed back
        mov rcx, [rbp + 104]
        mov [rax + 8], ecx              ; the triggers back
.done:
        xor eax, eax
        add rsp, 232
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
.keep:                                  ; v3.4.76: the level moved (r13) kept in its place, 0 .. 255
        test r13, r13
        jns .keep_low
        xor r13d, r13d
.keep_low:
        cmp r13, 255
        jle .keep_high
        mov r13d, 255
.keep_high:
        mov rax, [rbp + 216]
        mov [rbx + rax], r13d
        ret
.rand:                                  ; the program's _rand: seed (seed 1103515245 + 12345) & 0x7FFFFFFF, its >> 8
        mov rax, [rbp + 80]
        imul rax, 1103515245
        add rax, 12345
        and eax, 0x7FFFFFFF
        mov [rbp + 80], rax
        shr eax, 8
        ret
.spread:                                ; (rcx a, r12 k): the true neighbours of the k-th, T up by a, to 249 at most
        mov rsi, [rbp + 88]
        test rsi, rsi
        jz .spread_out
        mov rax, r12
        imul rax, [rbp + 96]
        add rsi, rax
        xor r8d, r8d
.spread_one:
        movsxd rax, dword [rsi + r8 * 4]
        test rax, rax
        js .spread_out
        cmp rax, [rbp + 16]
        jge .spread_next
        imul rax, [rbp + 32]
        add rax, [rbp + 24]
        movsxd rax, dword [rax]
        test rax, rax
        js .spread_next
        cmp rax, [rbp + 176]
        jge .spread_next
        imul rax, [rbp + 8]
        add rax, [rbp]
        movsxd rdx, dword [rax + 36]
        cmp rdx, 249
        jge .spread_next
        add rdx, rcx
        cmp rdx, 249
        jle .spread_set
        mov edx, 249
.spread_set:
        mov [rax + 36], edx
.spread_next:
        inc r8
        cmp r8, 8
        jb .spread_one
.spread_out:
        ret
.ask:                                   ; the rule's socket trigger on W (when the rule's trigger fired)
        mov rsi, [rbp + 168]
        movsxd rax, dword [rsi]
        imul rax, 12
        add rax, 4                      ; past the ops: the trigger's
        jmp .wops
.alive:                                 ; v3.4.73: the socket live on W - every step
        mov rsi, [rbp + 168]
        movsxd rax, dword [rsi]
        imul rax, 12
        add rax, 4
        lea rdx, [rax + 4]
        cmp rdx, [rbp + 48]
        ja .wops_out
        movsxd rdx, dword [rsi + rax]   ; how many trigger ops
        test rdx, rdx
        js .wops_out
        imul rdx, 12
        lea rax, [rax + rdx + 4]        ; past the trigger's: live's
.wops:                                  ; (rax: where a socket's count lies in the rule's row): its ops on W - add a,
        lea rdx, [rax + 4]              ; set a, cycle a m ((time a) & m), fold m, shift s, drop n v
        cmp rdx, [rbp + 48]
        ja .wops_out
        mov rsi, [rbp + 168]
        add rsi, rax
        movsxd r9, dword [rsi]
        test r9, r9
        jle .wops_out
        mov rdx, r9
        imul rdx, 12
        add rdx, rax
        add rdx, 4
        cmp rdx, [rbp + 48]
        ja .wops_out
        add rsi, 4
        mov rdi, [rbp + 128]
.wop:
        mov eax, [rsi]
        movsxd rcx, dword [rsi + 4]
        movsxd rdx, dword [rsi + 8]
        cmp eax, 1
        jne .wop_set
        add rdi, rcx
        jmp .wop_next
.wop_set:
        cmp eax, 2
        jne .wop_cycle
        mov rdi, rcx
        jmp .wop_next
.wop_cycle:
        cmp eax, 3
        jne .wop_fold
        mov rax, [rbp + 72]
        imul rax, rcx
        and rax, rdx
        mov rdi, rax
        jmp .wop_next
.wop_fold:
        cmp eax, 4
        jne .wop_shift
        cmp rdi, rcx
        jle .wop_next
        lea rax, [rcx + rcx + 1]
        sub rax, rdi
        mov rdi, rax
        jmp .wop_next
.wop_shift:
        cmp eax, 5
        jne .wop_drop
        sar rdi, cl
        jmp .wop_next
.wop_drop:
        cmp eax, 6
        jne .wop_next
        test rcx, rcx
        jle .wop_next
        call .rand
        xor edx, edx
        div rcx
        test rdx, rdx
        jnz .wop_next
        movsxd rdi, dword [rsi + 8]
.wop_next:
        add rsi, 12
        dec r9
        jnz .wop
        mov [rbp + 128], rdi
        mov [rbx + 40], edi
.wops_out:
        ret
.shade_ind:                             ; v3.4.82: as .shade, with the light bounced to the photon (rbx; its 17th)
        cmp qword [rbp + 8], 68
        jb .shade
        push r9
        mov dword [rbp + 184], 0
        mov ecx, 16
.si_ch:
        mov r9d, [rbx + 64]
        shr r9d, cl
        and r9d, 255
        shl r9, 2
        add r9, r8
        mov eax, edx
        shr eax, cl
        and eax, 255
        imul rax, r9
        sar rax, 10
        cmp rax, 255
        jle .si_ok
        mov eax, 255
.si_ok:
        shl eax, cl
        or [rbp + 184], eax
        sub ecx, 8
        jns .si_ch
        mov eax, [rbp + 184]
        pop r9
        ret
.shade:                                 ; (edx colour, r8 light) -> eax: each channel times the light / 1024, 255 at most
        mov dword [rbp + 184], 0
        mov ecx, 16
.shade_ch:
        mov eax, edx
        shr eax, cl
        and eax, 255
        imul rax, r8
        sar rax, 10
        cmp rax, 255
        jle .shade_ok
        mov eax, 255
.shade_ok:
        shl eax, cl
        or [rbp + 184], eax
        sub ecx, 8
        jns .shade_ch
        mov eax, [rbp + 184]
        ret
.mix:                                   ; (eax colour a, edx colour b, r8 m) -> eax: a with m / 1024 of b
        cmp r8, 1024
        jle .mix_m
        mov r8d, 1024
.mix_m:
        test r8, r8
        jns .mix_go
        xor r8d, r8d
.mix_go:
        mov [rbp + 192], eax
        mov dword [rbp + 200], 0
        mov ecx, 16
.mix_ch:
        mov eax, [rbp + 192]
        shr eax, cl
        and eax, 255
        mov r9d, edx
        shr r9d, cl
        and r9d, 255
        sub r9, rax
        imul r9, r8
        shl rax, 10
        add rax, r9
        sar rax, 10
        shl eax, cl
        or [rbp + 200], eax
        sub ecx, 8
        jns .mix_ch
        mov eax, [rbp + 200]
        ret
.level:                                 ; the program's _level: its base in its light, through the rule's colour ops
        movsxd rax, dword [rbx + 32]
        mov [rbp + 208], rax            ; b
        mov edx, [rbx + 16]
        mov r8, rax
        call .shade_ind
        mov r10d, eax                   ; c
        movsxd rax, dword [rbx + 44]
        test rax, rax
        jle .level_out
        cmp rax, [rbp + 56]
        jge .level_out
        imul rax, [rbp + 48]
        add rax, [rbp + 40]
        mov rsi, rax
        movsxd r11, dword [rsi]
        test r11, r11
        jle .level_out
        mov rax, r11
        imul rax, 12
        add rax, 4
        cmp rax, [rbp + 48]
        ja .level_out
        add rsi, 4
        movsxd rdi, dword [rbx + 36]    ; T
.level_op:
        mov eax, [rsi]
        cmp eax, 8
        jne .level_glow
        movsxd r8, dword [rsi + 8]      ; tint C k: towards C by T k
        imul r8, rdi
        mov edx, [rsi + 4]
        mov eax, r10d
        call .mix
        mov r10d, eax
        jmp .level_next
.level_glow:
        cmp eax, 9
        jne .level_season
        mov edx, [rbx + 16]             ; glow k: the light inside, by T k
        mov r8d, 1500
        call .shade
        mov edx, eax
        movsxd r8, dword [rsi + 4]
        imul r8, rdi
        mov eax, r10d
        call .mix
        mov r10d, eax
        jmp .level_next
.level_season:
        cmp eax, 10
        jne .level_glint
        mov r8, rdi                     ; season: T is the year (p = 4 T)
        shl r8, 2
        mov eax, [rbx + 16]
        cmp r8, 256
        jl .season_done
        cmp r8, 512
        jge .season_2
        sub r8, 256
        shl r8, 2
        mov edx, 0xD8812A
        call .mix
        jmp .season_done
.season_2:
        cmp r8, 768
        jge .season_3
        sub r8, 512
        shl r8, 2
        mov eax, 0xD8812A
        mov edx, 0x6A4A2A
        call .mix
        jmp .season_done
.season_3:
        sub r8, 768
        shl r8, 2
        mov edx, eax
        mov eax, 0x6A4A2A
        call .mix
.season_done:
        mov edx, eax
        mov r8, [rbp + 208]
        call .shade_ind
        mov r10d, eax
        jmp .level_next
.level_glint:
        cmp eax, 11
        jne .level_variant
        cmp rdi, 200                    ; glint: wet in the sun
        jle .level_next
        cmp qword [rbp + 208], 600
        jle .level_next
        lea r8, [rdi - 200]
        imul r8, 6
        mov edx, 0xC0D0FF
        mov eax, r10d
        call .mix
        mov r10d, eax
        jmp .level_next
.level_variant:
        cmp eax, 16
        jne .level_var2
        movsxd rax, dword [rsi + 4]     ; v3.4.76: level L - the colour ops after it read L
        cmp rax, 9
        je .level_lv
        cmp rax, 13
        jb .level_next
        cmp rax, 15
        ja .level_next
.level_lv:
        lea rcx, [rax * 4 + 4]
        cmp rcx, [rbp + 8]
        ja .level_next
        movsxd rdi, dword [rbx + rax * 4]
        jmp .level_next
.level_var2:
        cmp eax, 12
        jne .level_next
        movsxd rax, dword [rbx + 40]    ; variant C v: a photon whose W is v shows C
        movsxd rcx, dword [rsi + 8]
        cmp rax, rcx
        jne .level_next
        mov edx, [rsi + 4]
        mov r8d, 900
        mov eax, r10d
        call .mix
        mov r10d, eax
.level_next:
        add rsi, 12
        dec r11
        jnz .level_op
.level_out:
        mov [rbx + 12], r10d
        ret
; v3.4.60 (T126, Photon in the Engine): (picture, depths, points, camera) - every point drawn as a square of its
; colour where the camera sees it, the nearest kept (depths: the eye's distance, filled with a big number before).
; points: a picture, a row a point: x, y, z, colour (the rest of the row is the program's). camera: a picture of 18:
; mid x, mid y, focus, R (9 numbers, 1024 = 1, rows: right, up, away), the point looked at x, y, z, the distance,
; how many points, their spacing - so that c = R (p - at) / 1024, c.z + distance; x = mid x + c.x focus / c.z ...
sys_picture_points:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 112
        mov [rsp], rdi                  ; the picture
        mov [rsp + 8], rsi              ; the depths
        lea rax, [rdx + 16]
        mov [rsp + 16], rax             ; the points
        lea r15, [rcx + 16]             ; the camera's numbers
        mov rax, [rdi]
        cmp rax, [rsi]
        jne .out
        mov [rsp + 24], rax             ; wide
        mov rax, [rdi + 8]
        cmp rax, [rsi + 8]
        jne .out
        mov [rsp + 32], rax             ; tall
        mov rax, [rdx]
        shl rax, 2
        mov [rsp + 64], rax             ; v3.4.62: a point's row, as wide as the picture (x, y, z, colour, its levels)
        mov qword [rsp + 72], 0         ; v3.4.76: the pass - 0 the solid points, 1 the see-through ones
        xor ecx, ecx
        cmp rax, 64
        jb .levels
        mov ecx, 1                      ; a row of 16: X (13th), H, A (16th) - drawn by A and X
.levels:
        mov [rsp + 96], rcx
        movsxd rax, dword [r15 + 64]    ; how many
        cmp rax, [rdx + 8]
        jbe .count
        mov rax, [rdx + 8]
.count:
        mov [rsp + 40], rax
        xor r12d, r12d
.next:
        cmp r12, [rsp + 40]
        jae .pass_end
        mov rbx, r12
        imul rbx, [rsp + 64]
        add rbx, [rsp + 16]
        cmp qword [rsp + 96], 0
        je .solid
        movsxd rax, dword [rbx + 60]    ; A: 0 not drawn, 255 solid, between: see-through (the second pass)
        test rax, rax
        jle .skip
        cmp rax, 255
        jl .through
        cmp qword [rsp + 72], 0
        jne .skip
        jmp .solid
.through:
        cmp qword [rsp + 72], 0
        je .skip
        lea rcx, [rax + 1]
        mov [rsp + 80], rcx             ; A + 1
        mov ecx, 255
        sub rcx, rax
        mov [rsp + 88], rcx             ; 255 - A
.solid:
        movsxd r8, dword [rbx]
        movsxd rax, dword [r15 + 48]
        sub r8, rax                     ; dx
        movsxd r9, dword [rbx + 4]
        movsxd rax, dword [r15 + 52]
        sub r9, rax                     ; dy
        movsxd r10, dword [rbx + 8]
        movsxd rax, dword [r15 + 56]
        sub r10, rax                    ; dz
        cmp qword [rsp + 96], 0
        je .placed
        movsxd r11, dword [rbx + 52]    ; X: the point out along its normal, X / 2
        test r11, r11
        jz .placed
        movsxd rax, dword [rbx + 20]
        imul rax, r11
        sar rax, 11
        add r8, rax
        movsxd rax, dword [rbx + 24]
        imul rax, r11
        sar rax, 11
        add r9, rax
        movsxd rax, dword [rbx + 28]
        imul rax, r11
        sar rax, 11
        add r10, rax
.placed:
        movsxd rax, dword [r15 + 36]    ; away
        imul rax, r8
        movsxd rcx, dword [r15 + 40]
        imul rcx, r9
        add rax, rcx
        movsxd rcx, dword [r15 + 44]
        imul rcx, r10
        add rax, rcx
        sar rax, 10
        movsxd rcx, dword [r15 + 60]
        add rax, rcx
        cmp rax, 24
        jl .skip                        ; behind the eye or at it
        mov r13, rax                    ; z
        movsxd rax, dword [r15 + 12]    ; right
        imul rax, r8
        movsxd rcx, dword [r15 + 16]
        imul rcx, r9
        add rax, rcx
        movsxd rcx, dword [r15 + 20]
        imul rcx, r10
        add rax, rcx
        sar rax, 10
        movsxd rcx, dword [r15 + 8]
        imul rax, rcx
        cqo
        idiv r13
        movsxd rcx, dword [r15]
        add rax, rcx
        mov r14, rax                    ; x on the picture
        movsxd rax, dword [r15 + 24]    ; up
        imul rax, r8
        movsxd rcx, dword [r15 + 28]
        imul rcx, r9
        add rax, rcx
        movsxd rcx, dword [r15 + 32]
        imul rcx, r10
        add rax, rcx
        sar rax, 10
        movsxd rcx, dword [r15 + 8]
        imul rax, rcx
        cqo
        idiv r13
        movsxd rbp, dword [r15 + 4]
        sub rbp, rax                    ; y on the picture
        movsxd rax, dword [r15 + 68]    ; the spacing, as big as the eye sees it
        movsxd rcx, dword [r15 + 8]
        imul rax, rcx
        cqo
        idiv r13
        add rax, 2                      ; v3.4.64: a little over the spacing, so that neighbours meet
        cmp rax, 48                     ; (12 left gaps near the eye - a wall close by showed teeth)
        jle .size
        mov eax, 48
.size:
        mov [rsp + 48], rax
        mov rcx, rax
        shr rcx, 1
        sub r14, rcx
        sub rbp, rcx
        mov eax, [rbx + 12]
        mov [rsp + 56], rax             ; its colour
        xor r9d, r9d
.row:
        cmp r9, [rsp + 48]
        jae .skip
        lea r10, [rbp + r9]
        test r10, r10
        js .row_next
        cmp r10, [rsp + 32]
        jge .row_next
        imul r10, [rsp + 24]
        xor r8d, r8d
.col:
        cmp r8, [rsp + 48]
        jae .row_next
        lea rax, [r14 + r8]
        test rax, rax
        js .col_next
        cmp rax, [rsp + 24]
        jge .col_next
        add rax, r10
        mov rcx, [rsp + 8]
        movsxd rdx, dword [rcx + 16 + rax * 4]
        cmp r13, rdx
        jge .col_next
        cmp qword [rsp + 72], 0
        jne .blend
        mov [rcx + 16 + rax * 4], r13d
        mov rcx, [rsp]
        mov edx, [rsp + 56]
        mov [rcx + 16 + rax * 4], edx
.col_next:
        inc r8
        jmp .col
.row_next:
        inc r9
        jmp .row
.skip:
        inc r12
        jmp .next
.blend:                                 ; a see-through point over what is drawn there (its depth not kept)
        mov rcx, [rsp]
        lea rdi, [rcx + 16 + rax * 4]
        mov esi, [rdi]
        mov dword [rsp + 104], 0
        mov ecx, 16
.blend_ch:
        mov eax, esi
        shr eax, cl
        and eax, 255
        imul eax, dword [rsp + 88]
        mov r11d, [rsp + 56]
        shr r11d, cl
        and r11d, 255
        imul r11d, dword [rsp + 80]
        add eax, r11d
        shr eax, 8
        shl eax, cl
        or [rsp + 104], eax
        sub ecx, 8
        jns .blend_ch
        mov eax, [rsp + 104]
        mov [rdi], eax
        jmp .col_next
.pass_end:
        cmp qword [rsp + 72], 0
        jne .out
        cmp qword [rsp + 96], 0
        je .out
        mov qword [rsp + 72], 1         ; the see-through points, over the solid ones
        xor r12d, r12d
        jmp .next
.out:
        add rsp, 112
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
; v3.3.57 (T126, the DLSS road): the last picture carried to where a new eye sees it. (new, old, old depths, new
; depths, the step): every dot of `old` whose depth (a picture of the same size: the eye's distance, 0 = sky, not
; carried) is known goes to where the new eye sees it - the nearer kept where two meet; the rest of `new` keeps
; depth -1 (a hole, picture_holes fills it). The step is a picture of 15 numbers (32 bits each, signed): the middle
; x, y, the focus, then for x, y, z of the new eye: a, b, c, t - so that, u = x - mid x, v = mid y - y, z = depth:
; R = z * (a u + b v + c) + t * focus * 1024; then x' = mid x + R.x * focus / R.z, y' = mid y - R.y * focus / R.z,
; depth' = R.z / (focus * 1024). (The Engine works a, b, c, t out from the two eyes; c is already times the focus.)
sys_picture_reproject:
        push rbx
        push rbp
        push r12
        push r13
        push r14
        push r15
        sub rsp, 88
        mov [rsp], rdi                  ; new
        mov [rsp + 8], rsi              ; old
        mov [rsp + 16], rdx             ; old depths
        mov [rsp + 24], rcx             ; new depths
        lea r15, [r8 + 16]              ; the step's numbers
        mov rax, [rsi]
        mov [rsp + 32], rax             ; wide
        mov rbx, [rsi + 8]
        mov [rsp + 40], rbx             ; tall
        cmp rax, [rdi]                  ; all four the same size, else nothing
        jne .out
        cmp rax, [rdx]
        jne .out
        cmp rax, [rcx]
        jne .out
        cmp rbx, [rdi + 8]
        jne .out
        cmp rbx, [rdx + 8]
        jne .out
        cmp rbx, [rcx + 8]
        jne .out
        movsxd rax, dword [r15 + 8]     ; the focus
        test rax, rax
        jle .out
        shl rax, 10
        mov [rsp + 48], rax             ; K = focus * 1024
        mov rcx, rax
        mov rax, 1
        shl rax, 40
        xor edx, edx
        div rcx
        mov [rsp + 56], rax             ; 2^40 / K
        mov rax, [rsp + 48]
        imul rax, rax, 24
        mov [rsp + 64], rax             ; nearer than 24: not carried
        mov rdi, [rsp + 24]             ; the new depths: all holes
        mov rcx, [rsp + 32]
        imul rcx, [rsp + 40]
        add rdi, 16
        mov eax, -1
        rep stosd
        xor r12d, r12d                  ; y
.row:
        cmp r12, [rsp + 40]
        jae .out
        xor r13d, r13d                  ; x
.dot:
        cmp r13, [rsp + 32]
        jae .row_next
        mov r14, r12
        imul r14, [rsp + 32]
        add r14, r13                    ; where in the old
        mov rax, [rsp + 16]
        movsxd rbp, dword [rax + 16 + r14 * 4]     ; z
        test rbp, rbp
        jle .dot_next
        movsxd r8, dword [r15]          ; u = x - mid x
        mov r9, r13
        sub r9, r8
        movsxd r8, dword [r15 + 4]      ; v = mid y - y
        sub r8, r12
        ; R.z first
        movsxd rax, dword [r15 + 44]
        imul rax, r9
        movsxd rcx, dword [r15 + 48]
        imul rcx, r8
        add rax, rcx
        movsxd rcx, dword [r15 + 52]
        add rax, rcx
        imul rax, rbp
        movsxd rcx, dword [r15 + 56]
        imul rcx, [rsp + 48]
        add rax, rcx
        cmp rax, [rsp + 64]
        jle .dot_next
        mov rbx, rax                    ; R.z
        mov rax, rbx
        imul rax, [rsp + 56]
        sar rax, 40
        cmp rax, 1
        jge .zq
        mov eax, 1
.zq:
        mov [rsp + 72], rax             ; depth'
        movsxd rax, dword [r15 + 8]
        shl rax, 32
        cqo
        idiv rbx
        mov r10, rax                    ; focus * 2^32 / R.z
        movsxd rax, dword [r15 + 12]    ; R.x
        imul rax, r9
        movsxd rcx, dword [r15 + 16]
        imul rcx, r8
        add rax, rcx
        movsxd rcx, dword [r15 + 20]
        add rax, rcx
        imul rax, rbp
        movsxd rcx, dword [r15 + 24]
        imul rcx, [rsp + 48]
        add rax, rcx
        imul rax, r10
        sar rax, 32
        movsxd rcx, dword [r15]
        add rax, rcx                    ; x'
        cmp rax, 0
        jl .dot_next
        cmp rax, [rsp + 32]
        jge .dot_next
        mov r11, rax
        movsxd rax, dword [r15 + 28]    ; R.y
        imul rax, r9
        movsxd rcx, dword [r15 + 32]
        imul rcx, r8
        add rax, rcx
        movsxd rcx, dword [r15 + 36]
        add rax, rcx
        imul rax, rbp
        movsxd rcx, dword [r15 + 40]
        imul rcx, [rsp + 48]
        add rax, rcx
        imul rax, r10
        sar rax, 32
        movsxd rcx, dword [r15 + 4]
        sub rcx, rax                    ; y'
        cmp rcx, 0
        jl .dot_next
        cmp rcx, [rsp + 40]
        jge .dot_next
        imul rcx, [rsp + 32]
        add rcx, r11                    ; where in the new
        mov rdx, [rsp + 24]
        movsxd rax, dword [rdx + 16 + rcx * 4]
        mov r11, [rsp + 72]
        cmp rax, -1
        je .put
        cmp rax, r11
        jle .dot_next                   ; a nearer one is there
.put:
        mov [rdx + 16 + rcx * 4], r11d
        mov rax, [rsp + 8]
        mov eax, [rax + 16 + r14 * 4]
        mov rdx, [rsp]
        mov [rdx + 16 + rcx * 4], eax
.dot_next:
        inc r13
        jmp .dot
.row_next:
        inc r12
        jmp .row
.out:
        add rsp, 88
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret

sys_picture_holes:                      ; (picture, depths): every run of dots whose depth is -1 takes the farther of the
        push rbx                        ; two known dots beside it in its row (v3.4.59: the far one is what the moving eye
        push r12                        ; has uncovered - the floor or the wall behind a thing, not the thing drawn wider;
        push r13                        ; before, always the one on the left). A row of holes only is left as it is.
        push r14
        push r15
        mov r8, [rdi]                   ; wide
        mov r9, [rdi + 8]               ; tall
        cmp r8, [rsi]
        jne .out
        cmp r9, [rsi + 8]
        jne .out
        xor r12d, r12d
.row:
        cmp r12, r9
        jae .out
        mov r13, r12
        imul r13, r8                    ; the row's first dot
        xor ecx, ecx                    ; x
.look:
        cmp rcx, r8
        jae .row_next
        lea rdx, [r13 + rcx]
        cmp dword [rsi + 16 + rdx * 4], -1
        je .run
        inc rcx
        jmp .look
.run:
        mov r14, rcx                    ; the run starts here
.run_end:
        inc rcx
        cmp rcx, r8
        jae .ends
        lea rdx, [r13 + rcx]
        cmp dword [rsi + 16 + rdx * 4], -1
        je .run_end
.ends:                                  ; r14 .. rcx - 1 are holes; pick the dot they take: r15
        test r14, r14
        jnz .has_left
        cmp rcx, r8
        jae .row_next                   ; holes from end to end
        mov r15, rcx                    ; only the right one
        jmp .fill
.has_left:
        lea r15, [r14 - 1]              ; the left one
        cmp rcx, r8
        jae .fill
        lea rdx, [r13 + r15]
        mov eax, [rsi + 16 + rdx * 4]
        lea rdx, [r13 + rcx]
        cmp eax, [rsi + 16 + rdx * 4]
        jge .fill                       ; the left one is as far or farther
        mov r15, rcx
.fill:
        lea rdx, [r13 + r15]
        mov eax, [rdi + 16 + rdx * 4]   ; its colour
        mov ebx, [rsi + 16 + rdx * 4]   ; its depth
        mov r10, r14
.put:
        cmp r10, rcx
        jae .look
        lea rdx, [r13 + r10]
        mov [rdi + 16 + rdx * 4], eax
        mov [rsi + 16 + rdx * 4], ebx
        inc r10
        jmp .put
.row_next:
        inc r12
        jmp .row
.out:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbx
        ret

sys_picture_show:                       ; (picture, x, y, times): into my window, every dot `times` dots wide and tall
        sub rsp, 56
        mov [rsp], rsi
        mov [rsp + 8], rdx
        mov rax, [rdi]
        mov [rsp + 16], rax
        mov rax, [rdi + 8]
        mov [rsp + 24], rax
        lea rax, [rdi + 16]
        mov [rsp + 32], rax
        mov [rsp + 40], rcx
        mov edi, 0x17
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 56
        ret
sys_data_take:                          ; (name of an object) -> where a copy of its DATA lies in my own memory (0: none);
        call ninux_find_copy                ; peek() reads it. For data read byte by byte many times: a map, a table (v3.1.16)
        test rax, rax
        jz ninux_nothing
        push rbx
        push r12
        mov rbx, rax
        mov rdi, [rbx + 0x58]
        add rdi, 8
        call rt_alloc
        mov r12, rax
        mov [rel ninux_data_kept], rax  ; (kept here too, so that the memory stays the program's)
        mov rdi, rax
        mov rsi, rbx
        add rsi, [rbx + 0x10]
        mov rcx, [rbx + 0x58]
        rep movsb
        mov rax, r12
        pop r12
        pop rbx
        ret
sys_peek:                               ; (where) -> the byte that stands there
        movzx eax, byte [rdi]
        ret
sys_data_code:                          ; (name of an object, i) -> byte i of its DATA; 0: beyond it
        push rsi
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        pop rsi
        test rax, rax
        jz ninux_nothing
        cmp rsi, [rax + 0x58]
        jae ninux_own_beyond
        add rax, [rax + 0x10]
        movzx eax, byte [rax + rsi]
        ret
sys_text_big:                           ; (x, y, text, colour, times): letters 1, 2, 3 ... times as big as the
        push rbx                        ; system's own (8 x 16 dots). They are drawn from the object `font`,
        push rbp                        ; a square of dots for every dot of a letter.
        push r12
        push r13
        push r14
        push r15
        sub rsp, 0x28
        mov [rsp], rdi
        mov [rsp + 8], rsi
        mov r12, rdx
        mov r13, rcx
        mov r14, r8
        test r14, r14
        jle ninux_big_out
        lea rdi, [rel ninux_font_name]
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz ninux_big_out
        mov r15, rax
        add r15, [rax + 0x10]           ; 256 letters, 16 rows each, a byte a row
ninux_big_letter:
        movzx eax, byte [r12]
        test eax, eax
        jz ninux_big_out
        inc r12
        shl eax, 4
        lea rbx, [r15 + rax]
        xor ebp, ebp                    ; the row
ninux_big_row:
        movzx eax, byte [rbx + rbp]
        mov [rsp + 16], rax
        mov qword [rsp + 24], 0         ; the column
ninux_big_dot:
        mov rcx, [rsp + 24]
        mov edx, 0x80
        shr edx, cl
        test [rsp + 16], edx
        jz ninux_big_next
        mov qword [rsp + 32], 1         ; how many dots in a row stand side by side: one square for them all
ninux_big_run:
        mov rcx, [rsp + 24]
        add rcx, [rsp + 32]
        cmp rcx, 8
        jae ninux_big_fill
        mov edx, 0x80
        shr edx, cl
        test [rsp + 16], edx
        jz ninux_big_fill
        inc qword [rsp + 32]
        jmp ninux_big_run
ninux_big_fill:
        mov rdi, [rsp + 24]
        imul rdi, r14
        add rdi, [rsp]
        mov rsi, rbp
        imul rsi, r14
        add rsi, [rsp + 8]
        mov rdx, [rsp + 32]
        imul rdx, r14
        mov rcx, r14
        mov r8, r13
        mov rax, [rel ninux_api]
        call [rax + 0x18]
        mov rax, [rsp + 32]
        dec rax
        add [rsp + 24], rax
ninux_big_next:
        inc qword [rsp + 24]
        cmp qword [rsp + 24], 8
        jb ninux_big_dot
        inc rbp
        cmp rbp, 16
        jb ninux_big_row
        lea rax, [r14*8]
        add [rsp], rax
        jmp ninux_big_letter
ninux_big_out:
        add rsp, 0x28
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret
sys_split:                              ; (0, 4 or 9): the screen whole, or split so that everything that runs is seen at once
        mov rsi, rdi
        mov edi, 0x0F
        NINUX_API 0x118
sys_shell_ask:                          ; (a line of the shell): carried out when the system next goes round; 0, or -1: one is on its way (v3.0.99)
        mov rsi, rdi
        mov edi, 0x12
        NINUX_API 0x118
sys_window_w:                           ; how wide my window is now; a program that asks can be pulled by its corner (v3.1.02)
        mov edi, 0x15
        NINUX_API 0x118
sys_window_h:                           ; how tall
        mov edi, 0x16
        NINUX_API 0x118
sys_shell_state:                        ; 0 nothing asked, 1 on its way, 2 the answer is there
        mov edi, 0x13
        NINUX_API 0x118
sys_stick_list:                         ; -> the last folder of a stick `files` listed, as it said it (v3.3.11, T145)
        mov rax, [rel ninux_stick_room]
        test rax, rax
        jnz .have
        mov edi, 0x2000
        call rt_alloc
        mov [rel ninux_stick_room], rax
.have:
        mov byte [rax], 0
        mov edi, 0x25
        mov rsi, rax
        mov edx, 0x2000
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        mov rax, [rel ninux_stick_room]
        ret
sys_shell_answer:                       ; -> what the shell said, a text (16 KB of room, taken once)
        mov rax, [rel ninux_shell_room]
        test rax, rax
        jnz ninux_shell_have
        mov edi, 0x4000
        call rt_alloc
        mov [rel ninux_shell_room], rax
ninux_shell_have:
        mov byte [rax], 0
        mov edi, 0x14
        mov rsi, rax
        mov edx, 0x4000
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        mov rax, [rel ninux_shell_room]
        ret
sys_task_mine:                          ; -> the place of the multiplexer this program runs in (v3.1.77)
        mov edi, 6
        NINUX_API 0x118
sys_join_place:                         ; -> the place of my other half in a joined window, -1: not joined (v3.3.41, T104)
        mov edi, 0x2b
        NINUX_API 0x118
sys_relay_put:                          ; (a name, a text): left under that name for another program -> its length + 1; 0: not taken (v3.1.76)
        sub rsp, 24
        mov [rsp], rdi
        mov [rsp + 8], rsi
        mov qword [rsp + 16], 0
        mov edi, 0x1B
ninux_relay_ask:
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 24
        test rax, rax
        jg ninux_relay_said
        xor eax, eax
ninux_relay_said:
        ret
sys_relay_has:                          ; (a name) -> the length + 1 of the text that waits under it; 0: none
        sub rsp, 24
        mov [rsp], rdi
        mov [rsp + 8], rsp
        mov qword [rsp + 16], 0
        mov edi, 0x1C
        jmp ninux_relay_ask
sys_relay_take:                         ; (a name) -> the text that waited under it, taken ("" if none)
        push rbx
        push r12
        push r13
        mov rbx, rdi
        call sys_relay_has
        lea r12, [rax + 8]
        mov rdi, r12
        call rt_alloc
        mov r13, rax
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r13
        mov [rsp + 16], r12
        lea rax, [rel ninux_relay_from]  ; v3.3.93 (T120): and who put it (relay_from)
        mov byte [rax], 0
        mov [rsp + 24], rax
        mov edi, 0x2C
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_relay_taken
        mov byte [r13], 0
ninux_relay_taken:
        mov rax, r13
        pop r13
        pop r12
        pop rbx
        ret
sys_relay_from:                         ; v3.3.93 (T120): () -> the name of the program that put the text relay_take took last
        mov edi, 16                     ; ("system": the kernel; "" none yet)
        call rt_alloc
        lea rsi, [rel ninux_relay_from]
        mov rcx, [rsi]
        mov [rax], rcx
        mov rcx, [rsi + 8]
        mov [rax + 8], rcx
        mov byte [rax + 15], 0
        ret
sys_relay_allow:                        ; v3.3.93 (T120): (names, a space between; "" anyone) -> 1: only they may put into my boxes
        mov rsi, rdi
        mov edi, 0x2D
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        test rax, rax
        jg ninux_relay_allowed
        xor eax, eax
ninux_relay_allowed:
        ret
sys_source_read:                        ; (a sector of the texts in the build - + 0x40000000: of the whole container of the stick -, sectors 1 .. 64) -> where they lie in my memory
        push rbx                        ; (peek reads them; the same room every time); 0: not read (v3.1.96)
        push r12
        mov rbx, rdi
        mov r12, rsi
        lea rax, [r12 - 1]
        cmp rax, 64
        jae ninux_source_none
        mov rax, [rel ninux_source_room]
        test rax, rax
        jnz ninux_source_have
        mov edi, 0x8008
        call rt_alloc
        mov [rel ninux_source_room], rax
ninux_source_have:
        sub rsp, 24
        mov [rsp], rbx
        mov [rsp + 8], rax
        mov [rsp + 16], r12
        mov edi, 0x20
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 24
        test rax, rax
        jle ninux_source_none
        mov rax, [rel ninux_source_room]
        jmp ninux_source_out
ninux_source_none:
        xor eax, eax
ninux_source_out:
        pop r12
        pop rbx
        ret
sys_gpu_state:                          ; -> 0 no guest on a core of its own, 1 it starts, 2 ready, 3 drawing (v3.2.65)
        xor esi, esi
        xor edx, edx
        xor ecx, ecx
ninux_gpu_ask:                          ; esi = what; rdx, rcx, r8: by it
        sub rsp, 40
        mov [rsp], rsi
        mov [rsp + 8], rdx
        mov [rsp + 16], rcx
        mov [rsp + 24], r8
        mov edi, 0x21
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 40
        ret
sys_gpu_send:                           ; (a list of numbers: the commands, width, height) -> the request's number; -1: not ready
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        mov r13, rdx
        mov rax, -1
        test bl, 1
        jnz ninux_gpu_send_out
        mov rdi, [rbx + 8]              ; 4 bytes a number, in a room of my own kept for it
        shl rdi, 2
        add rdi, 8
        cmp rdi, [rel ninux_gpu_size]
        jbe ninux_gpu_have
        mov [rel ninux_gpu_size], rdi
        call rt_alloc
        mov [rel ninux_gpu_room], rax
ninux_gpu_have:
        mov rdi, [rel ninux_gpu_room]
        mov rsi, [rbx + 24]
        mov rcx, [rbx + 8]
        xor edx, edx
ninux_gpu_word:
        cmp rdx, rcx
        jae ninux_gpu_words
        mov rax, [rsi + rdx * 8]
        sar rax, 1
        mov [rdi + rdx * 4], eax
        inc rdx
        jmp ninux_gpu_word
ninux_gpu_words:
        mov rdx, rdi
        shl rcx, 2
        mov r8, r12
        shl r8, 16
        or r8, r13
        mov esi, 1
        call ninux_gpu_ask
ninux_gpu_send_out:
        pop r13
        pop r12
        pop rbx
        ret
sys_gpu_started:                        ; -> a number the servant takes at its start (v3.2.66: its kept models go with it)
        xor edx, edx
        xor ecx, ecx
        xor r8d, r8d
        mov esi, 4
        jmp ninux_gpu_ask
sys_gpu_frame:                          ; (a picture of my own) -> how many pictures the GPU has made (the last is in it); 0: not yet
        mov rdx, rdi
        xor ecx, ecx
        xor r8d, r8d
        mov esi, 2
        jmp ninux_gpu_ask
sys_gpu_name:                           ; -> what draws (the GPU's renderer), "" if no guest serves it
        mov rax, [rel ninux_gpu_name]
        test rax, rax
        jnz ninux_gpu_name_have
        mov edi, 104
        call rt_alloc
        mov [rel ninux_gpu_name], rax
ninux_gpu_name_have:
        mov byte [rax], 0
        mov rdx, rax
        xor ecx, ecx
        xor r8d, r8d
        mov esi, 3
        call ninux_gpu_ask
        mov rax, [rel ninux_gpu_name]
        ret
sys_auth_get:                           ; (a field) -> my own value of it, kept by the system (T130); "" if none (v3.2.67)
        push rbx
        mov rbx, rdi
        call ninux_auth_room
        mov rdx, rax
        mov rsi, rbx
        mov ecx, 1024
        xor r8d, r8d
        xor r9d, r9d
        xor edi, edi
        call ninux_auth_ask
        test rax, rax
        jns ninux_auth_got
        mov rax, [rel ninux_auth_buf]
        mov byte [rax], 0
ninux_auth_got:
        mov rax, [rel ninux_auth_buf]
        pop rbx
        ret
sys_auth_fields:                        ; (an object) -> the names of the fields it has, "a,b" (a program of the system only)
        push rbx
        mov rbx, rdi
        call ninux_auth_room
        mov rdx, rax
        mov rsi, rbx
        mov ecx, 1024
        xor r8d, r8d
        xor r9d, r9d
        mov edi, 2
        call ninux_auth_ask
        test rax, rax
        jns ninux_auth_got
        mov rax, [rel ninux_auth_buf]
        mov byte [rax], 0
        jmp ninux_auth_got
sys_auth_machine:                       ; -> this machine's identity: its public key, 64 hex letters
        push rbx
        call ninux_auth_room
        mov rsi, rax
        mov byte [rax], 0
        xor edx, edx
        xor ecx, ecx
        xor r8d, r8d
        xor r9d, r9d
        mov edi, 3
        call ninux_auth_ask
        jmp ninux_auth_got
sys_auth_set:                           ; (object, field, value, the administrator's password) -> 1; -2 not allowed, -3 wrong password
        mov r8, rcx
        mov rcx, rdx
        mov rdx, rsi
        mov rsi, rdi
        xor r9d, r9d
        mov edi, 1
        jmp ninux_auth_ask
sys_auth_clear:                         ; (object, the password) -> 1: all its fields gone
        mov r8, rsi
        mov rsi, rdi
        xor edx, edx
        xor ecx, ecx
        xor r9d, r9d
        mov edi, 5
        jmp ninux_auth_ask
sys_auth_verify:                        ; (message, signature: 128 hex, public key: 64 hex) -> 1: signed by that key
        mov r8, 0
        mov rcx, rdx
        mov rdx, rsi
        mov rsi, rdi
        xor r9d, r9d
        mov edi, 4
ninux_auth_ask:                         ; edi = what; rsi, rdx, rcx, r8, r9 by it
        sub rsp, 56
        mov [rsp], rdi
        mov [rsp + 8], rsi
        mov [rsp + 16], rdx
        mov [rsp + 24], rcx
        mov [rsp + 32], r8
        mov [rsp + 40], r9
        mov edi, 0x22
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 56
        ret
ninux_auth_room:                        ; -> rax = a new room of 1032 bytes for the answer (a text the program keeps)
        mov edi, 1032
        call rt_alloc
        mov [rel ninux_auth_buf], rax
        ret
sys_wire_put:                           ; (a text): sent on the wire -> how many letters went; -1: this machine has no wire (v3.1.94)
        sub rsp, 24
        mov [rsp], rdi
        mov qword [rsp + 8], 0
        mov edi, 0x1E
ninux_wire_ask:
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 24
        ret
sys_wire_has:                           ; -> 1: something has come on the wire and waits; 0: nothing; -1: no wire
        sub rsp, 24
        mov qword [rsp], 0
        mov qword [rsp + 8], 0
        mov edi, 0x1F
        jmp ninux_wire_ask
sys_wire_take:                          ; -> what has come on the wire, a text of at most 4096 letters ("" if nothing)
        push rbx
        push r12
        push r13
        mov edi, 4104
        call rt_alloc
        mov r13, rax
        sub rsp, 32
        mov [rsp], r13
        mov qword [rsp + 8], 4096
        mov edi, 0x1F
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_wire_taken
        xor eax, eax
ninux_wire_taken:
        mov byte [r13 + rax], 0
        mov rax, r13
        pop r13
        pop r12
        pop rbx
        ret
sys_look_tell:                          ; (a list: ten colours by role, then 1 if the look is glass): the kernel draws every program by it (v3.1.91)
        xor eax, eax
        test dil, 1
        jnz .out
        cmp qword [rdi + 8], 11
        jb .out
        mov rsi, [rdi + 24]
        sub rsp, 56
        xor ecx, ecx
.next:
        mov rax, [rsi + rcx*8]
        sar rax, 1
        mov [rsp + rcx*4], eax
        inc ecx
        cmp ecx, 11
        jb .next
        mov dword [rsp + 44], 0
        mov edi, 0x1D
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 56
.out:
        ret
sys_image_part:                         ; (x, y, an object, where in its DATA): the picture that lies there (width, height, dots - the top
        push rbx                        ; byte of a dot says how solid it is) drawn from where it lies, mixed with what is under it
        push r12                        ; -> 1; 0: no such object, or nothing there (v3.1.89)
        push r13
        mov rbx, rdi
        mov r12, rsi
        mov r13, rcx
        mov rdi, rdx
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz .none
        lea rcx, [r13 + 8]
        cmp rcx, [rax + 0x58]
        ja .none
        mov rdx, rax
        add rdx, [rax + 0x10]
        add rdx, r13
        mov rdi, rbx
        mov rsi, r12
        mov ecx, 2
        mov rax, [rel ninux_api]
        call [rax + 0x20]
        mov eax, 1
        jmp .out
.none:
        xor eax, eax
.out:
        pop r13
        pop r12
        pop rbx
        ret
sys_base_room:                          ; -> how many sectors the database's own place on the disk has; 0: this disk has none (v3.1.65)
        push rbx
        mov edi, 0x18
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        test rax, rax
        jle ninux_base_none
        mov rbx, rax
        mov edi, 512
        call rt_alloc                   ; its last sector is read: a disk that does not reach so far has none
        sub rsp, 32
        lea rcx, [rbx - 1]
        mov [rsp], rcx
        mov [rsp + 8], rax
        mov qword [rsp + 16], 1
        mov edi, 0x19
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jle ninux_base_none
        mov rax, rbx
        pop rbx
        ret
ninux_base_none:
        xor eax, eax
        pop rbx
        ret
sys_base_read:                          ; (sector, sectors) -> what lies there, as a text ("" if it could not be read)
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        dec rsi
        cmp rsi, 0x8000
        jb ninux_base_read_some
        mov r12d, 1                     ; nothing asked: an empty text
        mov rbx, -1
ninux_base_read_some:
        mov rdi, r12
        shl rdi, 9
        add rdi, 8
        call rt_alloc
        mov r13, rax
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r13
        mov [rsp + 16], r12
        mov edi, 0x19
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_base_read_done
        mov byte [r13], 0
ninux_base_read_done:
        mov rax, r13
        pop r13
        pop r12
        pop rbx
        ret
sys_base_write:                         ; (sector, text) -> how many sectors were written; 0: not done
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        xor ecx, ecx
ninux_base_write_long:
        cmp byte [r12 + rcx], 0
        je ninux_base_write_sized
        inc rcx
        jmp ninux_base_write_long
ninux_base_write_sized:
        lea r13, [rcx + 512]            ; whole sectors, the zero that ends the text among them
        shr r13, 9
        mov rdi, r13
        shl rdi, 9
        call rt_alloc
        mov rdi, rax
        mov rsi, r12
        mov r12, rax
ninux_base_write_copy:
        lodsb
        test al, al
        jz ninux_base_write_copied
        stosb
        jmp ninux_base_write_copy
ninux_base_write_copied:
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r12
        mov [rsp + 16], r13
        mov edi, 0x1A
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_base_write_done
        xor eax, eax
ninux_base_write_done:
        pop r13
        pop r12
        pop rbx
        ret
; v3.3.15 (T154, step 3): the store - the same three calls as Base, on the store (pyton/storedisk.ptn), and a seal
sys_store_room:                         ; -> how many sectors the store has; 0: none on this disk, or locked
        push rbx
        mov edi, 0x26
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        test rax, rax
        jle ninux_store_none
        mov rbx, rax
        mov edi, 512
        call rt_alloc                   ; its last sector is read: a disk that does not reach so far has none
        sub rsp, 32
        lea rcx, [rbx - 1]
        mov [rsp], rcx
        mov [rsp + 8], rax
        mov qword [rsp + 16], 1
        mov edi, 0x27
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jle ninux_store_none
        mov rax, rbx
        pop rbx
        ret
ninux_store_none:
        xor eax, eax
        pop rbx
        ret
sys_store_read:                         ; (sector, sectors 1 .. 256) -> what lies there, as a text ("" if not read)
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        dec rsi
        cmp rsi, 0x100
        jb ninux_store_read_some
        mov r12d, 1                     ; nothing asked: an empty text
        mov rbx, -1
ninux_store_read_some:
        mov rdi, r12
        shl rdi, 9
        add rdi, 8
        call rt_alloc
        mov r13, rax
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r13
        mov [rsp + 16], r12
        mov edi, 0x27
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_store_read_done
        mov byte [r13], 0
ninux_store_read_done:
        mov rax, r13
        pop r13
        pop r12
        pop rbx
        ret
sys_store_write:                        ; (sector, text) -> how many sectors were written; 0: not done
        push rbx
        push r12
        push r13
        mov rbx, rdi
        mov r12, rsi
        xor ecx, ecx
ninux_store_write_long:
        cmp byte [r12 + rcx], 0
        je ninux_store_write_sized
        inc rcx
        jmp ninux_store_write_long
ninux_store_write_sized:
        lea r13, [rcx + 512]            ; whole sectors, the zero that ends the text among them
        shr r13, 9
        mov rdi, r13
        shl rdi, 9
        call rt_alloc
        mov rdi, rax
        mov rsi, r12
        mov r12, rax
ninux_store_write_copy:
        lodsb
        test al, al
        jz ninux_store_write_copied
        stosb
        jmp ninux_store_write_copy
ninux_store_write_copied:
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r12
        mov [rsp + 16], r13
        mov edi, 0x28
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jg ninux_store_write_done
        xor eax, eax
ninux_store_write_done:
        pop r13
        pop r12
        pop rbx
        ret
sys_store_seal:                         ; (text) -> its seal: 32 letters only the system can reckon ("" none)
        push rbx
        push r12
        mov rbx, rdi
        xor ecx, ecx
.long:
        cmp byte [rbx + rcx], 0
        je .sized
        inc rcx
        jmp .long
.sized:
        mov r12, rcx
        mov edi, 40
        call rt_alloc
        mov byte [rax], 0
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r12
        mov [rsp + 16], rax
        mov rbx, rax
        mov edi, 0x29
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        mov rax, rbx
        pop r12
        pop rbx
        ret
sys_store_ask:                          ; (question) -> the keeper's answer (v3.3.17, T154 step 5 / T73: pyton/storehere.ptn)
        push rbx                        ; the answer comes into a room of 2 MB taken once from the system, then
        push r12                        ; is copied into a text of its own length
        push r13
        mov rbx, rdi
        xor ecx, ecx
.long:
        cmp byte [rbx + rcx], 0
        je .sized
        inc rcx
        jmp .long
.sized:
        mov r12, rcx
        mov rax, [rel ninux_keeper_room]
        test rax, rax
        jnz .have
        mov edi, 0x200000
        mov rax, [rel ninux_api]
        call [rax + 0xB0]
        mov [rel ninux_keeper_room], rax
        test rax, rax
        jz .none
.have:
        sub rsp, 32
        mov [rsp], rbx
        mov [rsp + 8], r12
        mov [rsp + 16], rax
        mov qword [rsp + 24], 0x200000
        mov edi, 0x2A
        mov rsi, rsp
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        add rsp, 32
        test rax, rax
        jz .none
        mov r13, rax                    ; its length + 1
        mov rdi, rax
        call rt_alloc
        mov rdi, rax
        mov rsi, [rel ninux_keeper_room]
        mov rcx, r13
        mov rbx, rax
        rep movsb
        mov rax, rbx
        pop r13
        pop r12
        pop rbx
        ret
.none:
        mov edi, 8
        call rt_alloc
        mov byte [rax], 0
        pop r13
        pop r12
        pop rbx
        ret
sys_language:                           ; (0): the system speaks English again (v3.0.98)
        mov rsi, rdi
        mov edi, 0x11
        NINUX_API 0x118
sys_cabinet_top:                        ; how many objects the cabinet itself has (the drawers' ones follow them)
        xor edi, edi
        NINUX_API 0x110
sys_drawer_first:                       ; (the number of a drawer object) -> the number of its first object; -1: no drawer
        mov rsi, rdi
        mov edi, 2
        NINUX_API 0x110
sys_drawer_count:                       ; (the number of a drawer object) -> how many objects it holds
        mov rsi, rdi
        mov edi, 2
        mov rax, [rel ninux_api]
        call [rax + 0x110]
        cmp rax, -1
        je ninux_nothing_zero
        mov rax, rdx
        ret
ninux_nothing_zero:
        xor eax, eax
        ret
sys_ob_flags:                           ; (number of the object) -> the number at 0x50 of its header (bit 0: not on the desk)
        mov rax, [rel ninux_api]
        call [rax + 0x60]
        test rax, rax
        jz ninux_nothing
        call ninux_head                 ; v3.4.57 (T70)
        mov eax, [rax + 0x50]
        ret
sys_ob_state:                           ; (number of the object) -> the number at 0x38 of its header (3: locked)
        mov rax, [rel ninux_api]
        call [rax + 0x60]
        test rax, rax
        jz ninux_nothing
        call ninux_head                 ; v3.4.57 (T70)
        mov rax, [rax + 0x38]
        ret
sys_open_with:                          ; (a program, one of its sockets, an object): start the program as a task
        push rbx                        ; on that object ("net", "show", a page) -> -1: one of them is not there
        push r12
        push r13
        mov r12, rsi
        mov r13, rdx
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        test rax, rax
        jz ninux_with_none
        mov rbx, rax
        mov rdi, r13
        mov rax, [rel ninux_api]
        call [rax + 0x68]
        test rax, rax
        jz ninux_with_none
        mov rcx, rax
        xor edi, edi
        mov rsi, rbx
        mov rdx, r12
        xor r8d, r8d
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        jmp ninux_with_out
ninux_with_none:
        mov rax, -1
ninux_with_out:
        pop r13
        pop r12
        pop rbx
        ret
sys_task_name:                          ; (a place of the multiplexer, 1 .. 7) -> the name of the program there, "" if none
        push rbx
        push r12
        mov rbx, rdi
        mov edi, 0x40
        call rt_alloc
        mov r12, rax
        mov edi, 2
        mov rsi, rbx
        mov rdx, r12
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        cmp rax, 1
        je ninux_task_named
        mov byte [r12], 0
ninux_task_named:
        mov rax, r12
        pop r12
        pop rbx
        ret
sys_task_focus:                         ; (a place): the keys go to that program, its window comes to the top
        mov rsi, rdi
        mov edi, 3
        NINUX_API 0x118
sys_task_flip:                          ; v3.3.98 (T178): (a place) the taskbar's click: in front -> put away (1), else shown (0)
        mov rsi, rdi
        mov edi, 0x2e
        NINUX_API 0x118
sys_task_close:                         ; v3.3.99 (T178): (a place) that program closed - the bubble's menu
        mov rsi, rdi
        mov edi, 0x2f
        NINUX_API 0x118
sys_split_empty:                        ; v3.4.00 (T03): -> 4 or 9 when an empty part of the split screen was clicked, else 0
        mov edi, 0x30
        NINUX_API 0x118
sys_keys_held:                          ; v3.4.03 (T09): -> 1 Shift, 2 Ctrl, 4 Alt (added) held now
        mov edi, 0x31
        NINUX_API 0x118
sys_mouse_wheel:                        ; v3.4.20 (T08): -> the wheel's turns since last asked (more than 0: down)
        mov edi, 0x32
        NINUX_API 0x118
sys_split_mode:                         ; v3.4.28 (T03): (0 none, 1 a click, 2 a double click) makes a part active -> what it was
        mov rsi, rdi
        mov edi, 0x33
        NINUX_API 0x118
sys_bar_edge:                           ; v3.4.30 (T114): (1 the taskbar at the top, 0 at the bottom) -> what it was
        mov rsi, rdi
        mov edi, 0x34
        NINUX_API 0x118
sys_tile_windows:                       ; v3.4.41 (T03): (4 or 9: the windows side by side in tiles, 0: back) -> how many
        mov rsi, rdi
        mov edi, 0x35
        NINUX_API 0x118
sys_tasks_changes:                      ; -> a number that grows whenever a program starts, ends or comes to the top
        mov edi, 4
        NINUX_API 0x118
sys_task_focused:                       ; -> the place of the program the keys go to (0: the desktop)
        mov edi, 5
        NINUX_API 0x118

sys_data_dump:                          ; (name of an object, a new name): its DATA out, as an object of
        push rsi                        ; its own; the object keeps them. -> 0 no such object or no DATA
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        pop rdi
        test rax, rax
        jz ninux_nothing
        mov rcx, [rax + 0x58]
        test rcx, rcx
        jz ninux_dump_none
        mov rsi, rax
        add rsi, [rax + 0x10]
        lea r10, [rel ninux_meta_data]
        mov r11d, ninux_meta_data_end - ninux_meta_data
        push rcx
        call ninux_save_sized
        pop rax                         ; how many bytes went out
        ret
ninux_dump_none:
        xor eax, eax
        ret

sys_save_text:                          ; (name, text): keep the text as an object of the cabinet
        lea r10, [rel ninux_meta_text]
        mov r11d, ninux_meta_text_end - ninux_meta_text
        jmp ninux_save
sys_save_page:                          ; (name, html): keep it as a page
        lea r10, [rel ninux_meta_page]
        mov r11d, ninux_meta_page_end - ninux_meta_page
ninux_save:                             ; the object is made here whole, as the old runtime made it:
        mov rcx, -1                     ; header, DATA, META, the end - the system gives the identity
ninux_save_sized:                       ; rcx = the length of the DATA (-1: a text, up to its zero)
        push rbx
        push r12
        push r13
        push r14
        push r15
        push rbp
        mov r12, rdi
        mov r13, rsi
        mov r15, r10
        mov rbp, r11
        mov r14, rcx
        cmp rcx, -1
        jne ninux_save_make
        xor r14d, r14d
ninux_save_length:
        cmp byte [r13 + r14], 0
        je ninux_save_make
        inc r14
        jmp ninux_save_length
ninux_save_make:
        lea rbx, [r14 + 0x70]
        and rbx, -8                     ; where META starts
        lea rdi, [rbp + rbx + 0x17]
        and rdi, -8                     ; the size of the object
        push rdi
        call rt_alloc
        pop rcx
        mov rdx, rax
        mov dword [rdx], 0x41534D4F     ; 'OMSA'
        mov dword [rdx + 0x04], 4
        mov [rdx + 0x08], rcx
        mov qword [rdx + 0x10], 0x68
        mov [rdx + 0x18], rbx
        mov qword [rdx + 0x38], 1
        mov dword [rdx + 0x48], 2
        mov eax, [rel ninux_rating]
        shl eax, 8
        mov [rdx + 0x50], eax
        mov [rdx + 0x58], r14
        lea rdi, [rdx + 0x68]
        mov rsi, r13
        push rcx
        mov rcx, r14
        rep movsb
        lea rdi, [rdx + rbx]
        mov rsi, r15
        mov rcx, rbp
        rep movsb
        pop rcx
        lea rax, [rdx + rcx - 0x10]
        mov [rax], rcx
        mov dword [rax + 8], 0x4F4D5341 ; 'ASMO'
        mov rdi, r12
        mov rsi, rdx
        mov rdx, rcx
        mov rax, [rel ninux_api]
        call [rax + 0xE0]
        pop rbp
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbx
        ret

ninux_meta_text:
        db 'type:text', 0, 'kind:text', 0, 'data:text saved by a PyTon program', 0, 0
ninux_meta_text_end:
ninux_meta_page:
        db 'type:page', 0, 'kind:page', 0, 'lang:html', 0, 'data:a page made inside NinuxOS', 0, 0
ninux_meta_page_end:
ninux_meta_data:
        db 'type:data', 0, 'kind:data', 0, 'data:the DATA of an object, taken out by data dump', 0, 0
ninux_meta_data_end:
ninux_meta_image:
        db 'type:image', 0, 'kind:image', 0, 'data:a picture saved by a PyTon program', 0, 0
ninux_meta_image_end:
ninux_meta_sound:
        db 'type:sound', 0, 'kind:sound', 0, 'data:a sound made by a PyTon program (48000 a second, 16 bits, two channels)', 0, 0
ninux_meta_sound_end:
; ---- v3.3.00: smooth letters and the new frame (the look of the mobile version) --------------------------------
; The object `letters` (tools/smooth_letters.py; its form is written there): faces of smooth letters, a byte of
; how solid each dot is. text() draws with face 0 - the kernel's own cell, 8 x 16, so nothing moves; text_ui()
; with the faces of Inter. A letter is tinted once for each colour asked and kept (a picture of the system's own:
; width, height, 4 bytes a dot, the top byte how solid), then drawn mixed with what is under it (+0x20, way 2) -
; one picture for one letter. The pictures are kept: what a window was told to draw is drawn later, from where it
; lies (the multiplexer keeps a note of the place, not a copy), so a letter is never made in a place used again.
; The classic letters: the object `letters_way` saying "classic" (Settings), or no object `letters`.
; ---- v3.4.57 (T70): the cabinet read through doors that copy --------------------------------------------------
; With `ownpages on` the cabinet's objects are closed to a program; what it reads of one itself is a copy in its own
; memory, made by the kernel (0x36, by name - the same keys as the search). The copies are kept (32, the oldest
; given back first) until the cabinet changes, so a picture or a text read again is not copied again.
ninux_find_copy:                        ; rdi = a name -> rax = a copy of that object in my memory; 0: none
        push rbx
        push r12
        push r13
        mov r12, rdi
        mov rax, [rel ninux_api]
        call [rax + 0xF0]               ; the cabinet changed: every copy given back
        cmp rax, [rel ninux_fc_seen]
        je .look
        mov [rel ninux_fc_seen], rax
        xor ebx, ebx
.free:
        cmp ebx, 32
        jae .freed
        lea rdx, [rel ninux_fc_ptrs]
        mov rdi, [rdx + rbx*8]
        mov qword [rdx + rbx*8], 0
        inc ebx
        test rdi, rdi
        jz .free
        mov rax, [rel ninux_api]
        call [rax + 0xB8]
        jmp .free
.freed:
        lea rdi, [rel ninux_fc_names]
        xor eax, eax
        mov ecx, 32 * 32
        rep stosb
.look:
        xor ebx, ebx
.slot:
        cmp ebx, 32
        jae .make
        lea rdx, [rel ninux_fc_ptrs]
        cmp qword [rdx + rbx*8], 0
        je .slot_next
        mov rsi, rbx
        shl rsi, 5
        lea rdx, [rel ninux_fc_names]
        add rsi, rdx
        xor ecx, ecx
.letter:
        mov al, [r12 + rcx]
        cmp al, [rsi + rcx]
        jne .slot_next
        test al, al
        jz .hit
        inc ecx
        cmp ecx, 31
        jb .letter
.slot_next:
        inc ebx
        jmp .slot
.hit:
        lea rdx, [rel ninux_fc_ptrs]
        mov rax, [rdx + rbx*8]
        jmp .out
.make:
        mov rdi, r12
        call ninux_copy_new
        test rax, rax
        jz .out
        mov r13, rax
        mov rbx, [rel ninux_fc_next]
        lea rax, [rbx + 1]
        and eax, 31
        mov [rel ninux_fc_next], rax
        lea rdx, [rel ninux_fc_ptrs]
        mov rdi, [rdx + rbx*8]
        mov [rdx + rbx*8], r13
        test rdi, rdi
        jz .name
        mov rax, [rel ninux_api]
        call [rax + 0xB8]               ; the oldest given back
.name:
        mov rdi, rbx
        shl rdi, 5
        lea rdx, [rel ninux_fc_names]
        add rdi, rdx
        xor ecx, ecx
.name_letter:
        mov al, [r12 + rcx]
        mov [rdi + rcx], al
        test al, al
        jz .named
        inc ecx
        cmp ecx, 31
        jb .name_letter
        mov byte [rdi], 0               ; (a name too long is not kept: copied anew each time)
.named:
        mov rax, r13
.out:
        pop r13
        pop r12
        pop rbx
        ret

ninux_copy_new:                         ; rdi = a name -> rax = a new copy of that object (mine to give back); 0: none
        push rbx
        push r12
        push r13
        mov r12, rdi
        mov edi, 0x36
        mov rsi, r12
        xor edx, edx
        xor r8d, r8d
        mov rax, [rel ninux_api]
        call [rax + 0x118]              ; its size
        cmp rax, 0x60
        jl .none
        cmp rax, 0x1C00000              ; (bigger than my memory can hold: none - 28 of the 32 MB, v3.4.63)
        ja .none
        mov r13, rax
        mov rdi, rax
        mov rax, [rel ninux_api]
        call [rax + 0xB0]
        test rax, rax
        jz .none
        mov rbx, rax
        mov edi, 0x36
        mov rsi, r12
        mov rdx, rbx
        mov r8, r13
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        cmp rax, r13
        je .made
        mov rdi, rbx
        mov rax, [rel ninux_api]
        call [rax + 0xB8]
.none:
        xor eax, eax
        jmp .out
.made:
        mov rax, rbx
.out:
        pop r13
        pop r12
        pop rbx
        ret

ninux_letters_copy:                     ; rdi = `letters` -> rax = a copy of my own (the one before given back)
        push rdi
        mov rdi, [rel ninux_lt_copy]
        mov qword [rel ninux_lt_copy], 0
        test rdi, rdi
        jz .new
        mov rax, [rel ninux_api]
        call [rax + 0xB8]
.new:
        pop rdi
        call ninux_copy_new
        mov [rel ninux_lt_copy], rax
        ret

ninux_head:                             ; rax = an object (a handle) -> rax = its first 0x60 bytes, copied (0s: none)
        mov rsi, rax
        lea rdi, [rel ninux_hd_buf]
        xor eax, eax
        mov ecx, 12
        rep stosq
        mov edi, 0x38
        lea rdx, [rel ninux_hd_buf]
        mov r8d, 0x60
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        lea rax, [rel ninux_hd_buf]
        ret

ninux_letters:                          ; -> rax = the DATA of `letters`, or 0: the classic letters
        mov rax, [rel ninux_api]
        call [rax + 0xF0]               ; looked for again only when the cabinet changed
        cmp rax, [rel ninux_lt_seen]
        je .have
        mov [rel ninux_lt_seen], rax
        mov qword [rel ninux_lt_data], 0
        lea rdi, [rel ninux_lt_way]
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz .find
        cmp qword [rax + 0x58], 0
        je .find
        mov rdx, rax
        add rdx, [rax + 0x10]
        cmp byte [rdx], 'c'
        je .have
.find:
        lea rdi, [rel ninux_lt_name]
        call ninux_letters_copy             ; v3.4.57 (T70): a copy of my own
        test rax, rax
        jz .have
        cmp qword [rax + 0x58], 64
        jb .have
        mov rdx, rax
        add rdx, [rax + 0x10]
        cmp dword [rdx], 0x314C584E     ; 'NXL1'
        jne .have
        mov [rel ninux_lt_data], rdx
.have:
        mov rax, [rel ninux_lt_data]
        ret

ninux_lt_slot:                          ; edi = a colour -> rax = its 8 x 256 places for tinted letters; 0: no room left
        and edi, 0xFFFFFF
        lea rdx, [rel ninux_lt_cols]
        xor ecx, ecx
.look:
        cmp rcx, [rel ninux_lt_used]
        jae .new
        cmp edi, [rdx + rcx*4]
        je .found
        inc rcx
        jmp .look
.found:
        lea rdx, [rel ninux_lt_tabs]
        mov rax, [rdx + rcx*8]
        ret
.new:
        cmp rcx, 24                     ; at most 24 colours: after them the classic letters
        jae .full
        push rbx
        push r12
        mov ebx, edi
        mov r12, rcx
        mov edi, 16384
        mov rax, [rel ninux_api]
        call [rax + 0xB0]
        test rax, rax
        jz .nomem
        push rdi
        mov rdi, rax
        mov ecx, 2048
        mov rdx, rax
        xor eax, eax
        rep stosq
        mov rax, rdx
        pop rdi
        lea rdx, [rel ninux_lt_cols]
        mov [rdx + r12*4], ebx
        lea rdx, [rel ninux_lt_tabs]
        mov [rdx + r12*8], rax
        inc qword [rel ninux_lt_used]
        pop r12
        pop rbx
        ret
.nomem:
        pop r12
        pop rbx
.full:
        xor eax, eax
        ret

ninux_lt_glyph:                         ; rdi, rsi = x, y; edx = the face; ecx = the letter -> rax = how far the pen
        push rbx                        ; moves. The colour is ninux_lt_tint, its places ninux_lt_table.
        push rbp
        push r12
        push r13
        push r14
        push r15
        mov r12, rdi
        mov r13, rsi
        mov r14, [rel ninux_lt_data]
        mov eax, edx
        shl eax, 4
        mov ebx, [r14 + rax + 16]       ; the face's table (8 + 16 x face + 8)
        add rbx, r14
        mov eax, ecx
        imul eax, eax, 12
        add rbx, rax                    ; the letter's line in it
        movzx r15d, byte [rbx + 8]      ; how far the pen moves
        movzx eax, byte [rbx + 4]
        test eax, eax
        jz .done                        ; nothing to draw (the space)
        mov eax, edx
        shl eax, 8
        add eax, ecx
        mov rbp, [rel ninux_lt_table]
        lea rbp, [rbp + rax*8]          ; where its tinted picture is kept
        mov rax, [rbp]
        test rax, rax
        jnz .draw
        movzx eax, byte [rbx + 4]
        movzx ecx, byte [rbx + 5]
        imul eax, ecx
        push rax
        lea rdi, [rax*4 + 8]
        mov rax, [rel ninux_api]
        call [rax + 0xB0]
        pop rcx
        test rax, rax
        jz .done
        mov [rbp], rax
        movzx edx, byte [rbx + 4]
        mov [rax], edx
        movzx edx, byte [rbx + 5]
        mov [rax + 4], edx
        mov esi, [rbx]
        add rsi, r14
        lea rdi, [rax + 8]
        mov edx, [rel ninux_lt_tint]
.tint:
        movzx eax, byte [rsi]
        shl eax, 24
        or eax, edx
        mov [rdi], eax
        inc rsi
        add rdi, 4
        dec rcx
        jnz .tint
        mov rax, [rbp]
.draw:
        movsx rdi, byte [rbx + 6]
        add rdi, r12
        movsx rsi, byte [rbx + 7]
        add rsi, r13
        mov rdx, rax
        mov ecx, 2
        mov rax, [rel ninux_api]
        call [rax + 0x20]
.done:
        mov rax, r15
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret

ninux_lt_string:                        ; rdi, rsi = x, y; rdx = a text; ecx = the colour; r8d = the face; r9d = 1 draw,
        push rbx                        ; 0 only measure -> rax = its width in dots; -1: the classic letters (nothing drawn)
        push rbp
        push r12
        push r13
        push r14
        push r15
        mov r12, rdi
        mov r13, rsi
        mov rbx, rdx
        mov r14d, ecx
        mov r15d, r8d
        mov ebp, r9d
        call ninux_lang_text            ; v3.3.30 (T156): the text in the system's language, if it has one
        mov rbx, rax
        call ninux_letters
        test rax, rax
        jz .classic
        cmp r15d, [rax + 4]
        jae .classic
        test ebp, ebp
        jz .measure
        mov edi, 0x23                   ; v3.3.06 (T147): the colour as the look draws letters (light look: dark)
        mov esi, r14d
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        cmp rax, -1
        je .inked
        mov r14d, eax
.inked:
        mov edi, r14d
        call ninux_lt_slot
        test rax, rax
        jz .classic
        mov [rel ninux_lt_table], rax
        and r14d, 0xFFFFFF
        mov [rel ninux_lt_tint], r14d
        mov rbp, r12                    ; where it began
.next:
        movzx ecx, byte [rbx]
        test ecx, ecx
        jz .end
        inc rbx
        mov rdi, r12
        mov rsi, r13
        mov edx, r15d
        call ninux_lt_glyph
        add r12, rax
        jmp .next
.end:
        mov rax, r12
        sub rax, rbp
        jmp .out
.measure:
        mov edx, r15d
        shl edx, 4
        mov edx, [rax + rdx + 16]
        add rdx, rax                    ; the face's table
        xor eax, eax
.m:
        movzx ecx, byte [rbx]
        test ecx, ecx
        jz .out
        inc rbx
        imul ecx, ecx, 12
        movzx ecx, byte [rdx + rcx + 8]
        add rax, rcx
        jmp .m
.classic:
        mov rax, -1
.out:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret

ninux_lang_text:                        ; rbx = a text -> rax = it in the language the system speaks, or rbx itself
        cmp byte [rel ninux_lang_off], 0 ; (v3.3.30, T156): the kernel looks it up in lang_XX and writes the
        jne .same                       ; translation into ninux_lang_room; a program that shows English as
        xor r9d, r9d                    ; written (Langs) says text_as_is(1)
.len:
        cmp byte [rbx + r9], 0
        je .ask
        inc r9
        cmp r9, 0x1000
        jb .len
        jmp .same
.ask:
        test r9, r9
        jz .same
        lea rdx, [rel ninux_lang_ask]   ; the text, its length, the room, its size
        mov [rdx], rbx
        mov [rdx + 8], r9
        lea rcx, [rel ninux_lang_room]
        mov [rdx + 16], rcx
        mov qword [rdx + 24], 1024
        mov edi, 0x11
        mov esi, 1
        mov rax, [rel ninux_api]
        call [rax + 0x118]
        cmp rax, -1
        je .same
        lea rax, [rel ninux_lang_room]
        ret
.same:
        mov rax, rbx
        ret

sys_text_as_is:                         ; (1): my texts shown as written, never translated; (0) translated again
        mov [rel ninux_lang_off], dil
        ret

ninux_len8:                             ; rdi = a text -> rax = 8 x its length (the classic letters' width; at most 200)
        xor eax, eax
.l:
        cmp byte [rdi + rax], 0
        je .e
        inc rax
        cmp rax, 200
        jb .l
.e:
        shl rax, 3
        ret

sys_text_ui:                            ; (x, y, text, colour, face) -> its width: Inter (face 1 the words of an interface,
        push rdi                        ; 2 titles, 3 big, 4 small; 0 the mono of text()); the classic letters if there are none
        push rsi
        push rdx
        push rcx
        push r8
        mov r9d, 1
        call ninux_lt_string
        pop r8
        pop rcx
        pop rdx
        pop rsi
        pop rdi
        cmp rax, -1
        jne .done
        push rdx
        mov r8, -1
        mov rax, [rel ninux_api]
        call [rax + 0x30]
        pop rdi
        call ninux_len8
.done:
        ret

sys_icon_name:                          ; (x, y, name): the name under a desk icon (the tile at x, y), as Desk2 writes its own
        push rbx                        ; - Inter, white with a soft shadow, in the middle of the 96 dots (v3.3.06); the
        push r12                        ; classic letters if there are none
        push r13
        mov rbx, rdi
        mov r12, rsi
        mov r13, rdx
        mov r8d, 1
        xor r9d, r9d
        call ninux_lt_string
        cmp rax, -1
        je .mono
        shr rax, 1
        lea rdi, [rbx + 48]
        sub rdi, rax
        mov rbx, rdi
        inc rdi
        lea rsi, [r12 + 57]
        mov rdx, r13
        xor ecx, ecx
        mov r8d, 1
        mov r9d, 1
        call ninux_lt_string
        mov rdi, rbx
        lea rsi, [r12 + 56]
        mov rdx, r13
        mov ecx, 0xFFFFFE               ; (white no look changes: it lies on the wallpaper)
        mov r8d, 1
        mov r9d, 1
        call ninux_lt_string
        jmp .out
.mono:
        mov rdi, r13
        call ninux_len8
        shr rax, 1
        lea rdi, [rbx + 48]
        sub rdi, rax
        lea rsi, [r12 + 58]
        mov rdx, r13
        mov ecx, 0xFFFFFF
        call sys_text
.out:
        pop r13
        pop r12
        pop rbx
        ret

sys_text_ui_w:                          ; (text, face) -> how wide text_ui draws it
        push rdi
        mov rdx, rdi
        mov r8d, esi
        xor r9d, r9d
        call ninux_lt_string
        pop rdi
        cmp rax, -1
        jne .done
        call ninux_len8
.done:
        ret

ninux_frame_light:                      ; -> eax = 1 when the object `frame_look` says "light" (Settings, the look iOS day)
        lea rdi, [rel ninux_fr_name]
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz .no
        cmp qword [rax + 0x58], 0
        je .no
        mov rdx, rax
        add rdx, [rax + 0x10]
        cmp byte [rdx], 'l'
        jne .no
        mov eax, 1
        ret
.no:
        xor eax, eax
        ret

ninux_frame_side:                       ; -> eax = 0 left, 1 right, 2 mirror: the object `frame_side` (Settings)
        lea rdi, [rel ninux_fs_name]
        call ninux_find_copy                ; v3.4.57 (T70): a copy in my own memory
        test rax, rax
        jz .no
        cmp qword [rax + 0x58], 0
        je .no
        mov rdx, rax
        add rdx, [rax + 0x10]
        mov eax, 1
        cmp byte [rdx], 'r'
        je .yes
        mov eax, 2
        cmp byte [rdx], 'm'
        je .yes
.no:
        xor eax, eax
.yes:
        ret

ninux_btn:                              ; edi = a button's place on the left -> rdi = its x (sys_window: r12 x, r14 w)
        mov eax, [rel ninux_side_v]
        cmp eax, 1
        jb .left
        ja .mirror
        lea rdi, [rdi + r14 - 0x48]
        jmp .left
.mirror:
        neg rdi
        lea rdi, [rdi + r14 - 0xc]
.left:
        add rdi, r12
        ret

ninux_btn3d:                            ; rdi = x of a button, r13 = the window's y, r8d = its colour: a rim (darker; on the
        push rbx                        ; light bar 0xB4B4BA for the white), the body, a shade below, a shine above
        push r12
        mov rbx, rdi
        mov r12d, r8d
        mov eax, r8d
        mov ecx, eax
        and eax, 0xff00ff
        and ecx, 0x00ff00
        imul eax, eax, 184
        imul ecx, ecx, 184
        shr eax, 8
        shr ecx, 8
        and eax, 0xff00ff
        and ecx, 0x00ff00
        or eax, ecx
        cmp r12d, 0xFFFFFF
        jne .rim
        mov eax, 0xB4B4BA
.rim:
        mov r8d, eax
        mov rdi, rbx
        lea rsi, [r13 + 9]
        mov edx, 12
        mov ecx, 12
        mov r9d, 6
        call ninux_fill
        lea rdi, [rbx + 1]
        lea rsi, [r13 + 10]
        mov edx, 10
        mov ecx, 10
        mov r8d, r12d
        mov r9d, 5
        call ninux_fill
        lea rdi, [rbx + 2]
        lea rsi, [r13 + 15]
        mov edx, 8
        mov ecx, 5
        mov r8d, 0x26000000
        mov r9d, 3
        call ninux_fill
        lea rdi, [rbx + 3]
        lea rsi, [r13 + 11]
        mov edx, 6
        mov ecx, 3
        mov r8d, 0x99FFFFFF
        mov r9d, 1
        call ninux_fill
        pop r12
        pop rbx
        ret

ninux_title_clamp:                      ; rdi = the title's place from the middle, rdx = its width -> rdi kept clear
        cmp dword [rel ninux_side_v], 0 ; of the buttons (as the kernel's window_title_x)
        jne .right
        cmp rdi, 0x46
        jge .ok
        mov edi, 0x46
        ret
.right:
        mov rax, r14
        sub rax, 0x46
        sub rax, rdx
        cmp rdi, rax
        jle .low
        mov rdi, rax
.low:
        cmp rdi, 8
        jge .ok
        mov edi, 8
.ok:
        ret

ninux_fill:                             ; rdi, rsi, rdx, rcx = x, y, w, h; r8d = colour; r9d = radius (0: square)
        mov rax, [rel ninux_api]
        test r9d, r9d
        jz .sq
        jmp [rax + 0x140]
.sq:
        jmp [rax + 0x18]

sys_window:                             ; (x, y, w, h, title): the kernel's frame (the multiplexer keeps the window by
        push rbx                        ; it, and its three buttons answer where they are), then its title in Inter;
        push rbp                        ; in the look of the day the whole frame drawn light over it (v3.3.00)
        push r12
        push r13
        push r14
        push r15
        mov r12, rdi
        mov r13, rsi
        mov r14, rdx
        mov rbp, rcx
        mov rbx, r8
        call ninux_letters
        test rax, rax
        jnz .smooth
        mov rdi, r12                    ; the classic letters: the kernel's frame as it is
        mov rsi, r13
        mov rdx, r14
        mov rcx, rbp
        mov r8, rbx
        mov rax, [rel ninux_api]
        call [rax + 0x38]
        jmp .out
.smooth:
        lea rdi, [rel ninux_win_title]  ; v3.3.06: the title given to the kernel begins with 1 - "no title of yours"
        mov byte [rdi], 1               ; (kernel: window_title_x); its own drawn here, in Inter. Before, the kernel's
        xor ecx, ecx                    ; was covered by a block of the bar's colour, seen when the bar had a shine.
.copy:
        mov al, [rbx + rcx]
        mov [rdi + rcx + 1], al
        test al, al
        jz .copied
        inc ecx
        cmp ecx, 250
        jb .copy
        mov byte [rdi + rcx + 1], 0
.copied:
        mov r8, rdi
        mov rdi, r12
        mov rsi, r13
        mov rdx, r14
        mov rcx, rbp
        mov rax, [rel ninux_api]
        call [rax + 0x38]
        call ninux_frame_side           ; v3.3.06 (T148): left, right or mirrored (the kernel draws and answers so too)
        mov [rel ninux_side_v], eax
        mov r15d, 0x2C2C2E              ; the colour of the title bar (the kernel's, dark)
        call ninux_frame_light
        test eax, eax
        jz .cover
        mov r15d, 0xF7F7F9
        mov rdi, r12                    ; the look of the day: border, body, bar, its line, the three buttons
        mov rsi, r13
        mov rdx, r14
        mov rcx, rbp
        mov r8d, 0xC7C7CC
        mov r9d, 12
        call ninux_fill
        lea rdi, [r12 + 1]
        lea rsi, [r13 + 1]
        lea rdx, [r14 - 2]
        lea rcx, [rbp - 2]
        mov r8d, 0xF2F2F7
        mov r9d, 11
        call ninux_fill
        lea rdi, [r12 + 1]
        lea rsi, [r13 + 1]
        lea rdx, [r14 - 2]
        mov ecx, 0x28
        mov r8d, r15d
        mov r9d, 11
        call ninux_fill
        lea rdi, [r12 + 1]
        lea rsi, [r13 + 0x1d]
        lea rdx, [r14 - 2]
        mov ecx, 12
        mov r8d, 0xF2F2F7
        xor r9d, r9d
        call ninux_fill
        lea rdi, [r12 + 1]
        lea rsi, [r13 + 0x1d]
        lea rdx, [r14 - 2]
        mov ecx, 1
        mov r8d, 0xD1D1D6
        xor r9d, r9d
        call ninux_fill
        mov edi, 12                     ; white, green, red - with volume, as the kernel draws them (v3.3.12)
        call ninux_btn
        mov r8d, 0xFFFFFF
        call ninux_btn3d
        mov edi, 0x1e
        call ninux_btn
        mov r8d, 0x3EB370
        call ninux_btn3d
        mov edi, 0x30
        call ninux_btn
        mov r8d, 0xF35336
        call ninux_btn3d
        jmp .title
.cover:
.title:
        mov rdx, rbx                    ; its width in Inter SemiBold, then it, in the middle of the bar
        mov r8d, 2
        xor r9d, r9d
        call ninux_lt_string
        mov rdi, r14
        sub rdi, rax
        sar rdi, 1
        push rdx
        mov rdx, rax
        call ninux_title_clamp
        pop rdx
.at2:
        add rdi, r12
        lea rsi, [r13 + 6]
        mov rdx, rbx
        mov ecx, 0xF2F2F7
        cmp r15d, 0x2C2C2E
        je .ink
        mov ecx, 0x1C1C1E
.ink:
        mov r8d, 2
        mov r9d, 1
        call ninux_lt_string
.out:
        pop r15
        pop r14
        pop r13
        pop r12
        pop rbp
        pop rbx
        ret

        RT_DATA                         ; v3.3.36 (T69): the values apart from the code
ninux_key_name: db 'name', 0
ninux_font_name: db 'font', 0
ninux_own_name: times 16 db 0
ninux_open:     db 'open', 0
ninux_system_names:                     ; system(name): the number of the name is what the system is asked
        db 'cpu', 0, 'cores', 0, 'memory', 0, 'screen', 0, 'graphics', 0, 'disk', 0, 'version', 0
        db 'year', 0, 'month', 0, 'day', 0, 'hour', 0, 'minute', 0, 'second', 0, 'time', 0, 0
        align 8
ninux_rating:   dq 0
ninux_net_room: dq 0
ninux_relay_from: times 16 db 0      ; v3.3.93 (T120): who put the text taken last
ninux_shell_room: dq 0
ninux_data_kept: dq 0
ninux_source_room: dq 0
ninux_picture_kept: dq 0
ninux_gpu_room: dq 0
ninux_gpu_size: dq 0
ninux_gpu_name: dq 0
ninux_auth_buf: dq 0
ninux_fc_seen:  dq -1                   ; v3.4.57 (T70): the copies of objects read (ninux_find_copy)
ninux_fc_next:  dq 0
ninux_fc_ptrs:  times 32 dq 0
ninux_fc_names: times 32 * 32 db 0
ninux_hd_buf:   times 12 dq 0
ninux_lt_copy:  dq 0
ninux_mv_buf:   times 4096 db 0
ninux_lt_seen:  dq -1                   ; v3.3.00, the smooth letters: the cabinet's counter when last looked
ninux_lt_data:  dq 0
ninux_lt_used:  dq 0
ninux_lt_table: dq 0
ninux_lt_tabs:  times 24 dq 0
ninux_lt_cols:  times 24 dd 0
ninux_lt_tint:  dd 0, 0
ninux_lt_name:  db 'letters', 0
ninux_lt_way:   db 'letters_way', 0
ninux_fr_name:  db 'frame_look', 0
ninux_fs_name:  db 'frame_side', 0
        align 8
ninux_stick_room: dq 0
ninux_lang_off: dq 0
ninux_lang_ask: times 4 dq 0
ninux_lang_room: times 1024 db 0
ninux_keeper_room: dq 0
ninux_flat_stride: dq 0
ninux_flat_hw:  dq 0
ninux_flat_hh:  dq 0
ninux_flat_y1:  dq 0
ninux_flat_px:  dq 0
ninux_flat_py:  dq 0
        align 4
ninux_side_v:   dd 0
ninux_win_title: times 256 db 0
        align 8
        RT_TEXT
%endmacro
