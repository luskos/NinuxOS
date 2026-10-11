# Seed.asmo for AVR (ATmega2560)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
        jmp boot
boot:
        ldi r28, 255
        out 0x3d, r28
        ldi r28, 33
        out 0x3e, r28
        ldi r30, lo8(rodata)
        ldi r31, hi8(rodata)
        ldi r26, 0
        ldi r27, 2
        ldi r24, 15
        ldi r25, 6
copy:
        lpm r0, Z+
        st X+, r0
        sbiw r24, 1
        brne copy
        call f___start
halted:
        jmp halted
rt_mul:
        mul r22, r24
        movw r18, r0
        mul r22, r25
        add r19, r0
        mul r23, r24
        add r19, r0
        movw r24, r18
        ret
rt_div:
        eor r26, r26
        eor r27, r27
        ldi r18, 16
rt_div_bit:
        add r22, r22
        adc r23, r23
        adc r26, r26
        adc r27, r27
        cp r26, r24
        cpc r27, r25
        brcs . + 8
        sub r26, r24
        sbc r27, r25
        inc r22
        dec r18
        brne rt_div_bit
        ret
rt_shl:
rt_shl_bit:
        and r24, r24
        breq . + 10
        add r22, r22
        adc r23, r23
        dec r24
        brne rt_shl_bit
        movw r24, r22
        ret
rt_shr:
rt_shr_bit:
        and r24, r24
        breq . + 10
        asr r23
        ror r22
        dec r24
        brne rt_shr_bit
        movw r24, r22
        ret
f___start:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        call f_main
        jmp halted
f___putc:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, 193
        ldi r25, 0
        push r24
        push r25
        ldi r24, 24
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
L1:
        ldi r24, 192
        ldi r25, 0
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L2
        jmp L1
L2:
        ldi r24, 198
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        pop r31
        pop r30
        std Z+0, r24
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f___getc:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, 193
        ldi r25, 0
        push r24
        push r25
        ldi r24, 24
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldi r24, 192
        ldi r25, 0
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 128
        ldi r25, 0
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L3
        ldi r24, 255
        ldi r25, 255
        pop r29
        pop r28
        ret
L3:
        ldi r24, 198
        ldi r25, 0
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_puts:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
L5:
        ldd r25, Y+6
        ldd r24, Y+7
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L6
        ldd r25, Y+6
        ldd r24, Y+7
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+6, r25
        std Y+7, r24
        jmp L5
L6:
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_nl:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, 13
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldi r24, 10
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_say:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        call f_nl
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_putn:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L7
        ldi r24, 45
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldd r25, Y+6
        ldd r24, Y+7
        com r25
        neg r24
        sbci r25, 255
        std Y+6, r25
        std Y+7, r24
L7:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L9
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        call rt_div
        movw r24, r22
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
L9:
        ldi r24, 48
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        call rt_div
        movw r24, r26
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_same:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
L11:
        ldd r25, Y+8
        ldd r24, Y+9
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L13
        ldd r25, Y+8
        ldd r24, Y+9
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L13:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L12
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+8, r25
        std Y+9, r24
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+6, r25
        std Y+7, r24
        jmp L11
L12:
        ldd r25, Y+8
        ldd r24, Y+9
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_length:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
L14:
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L15
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L14
L15:
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_pad:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        call f_length
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+10
        ldd r24, Y+11
        std Y+3, r25
        std Y+4, r24
L16:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L18
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
L17:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L16
L18:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_put:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x91f
        lds r25, 0x920
        push r24
        push r25
        ldi r24, 16
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L19
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L19:
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        lds r24, 0x91f
        lds r25, 0x920
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+16
        ldd r24, Y+17
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+14
        ldd r24, Y+15
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+10
        ldd r24, Y+11
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        lds r24, 0x91f
        lds r25, 0x920
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x91f, r24
        sts 0x920, r25
        ldi r24, 1
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_find:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x91f
        lds r25, 0x920
        std Y+5, r25
        std Y+6, r24
L21:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L23
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L24
        ldd r25, Y+3
        ldd r24, Y+4
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L24:
L22:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L21
L23:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_run:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+10
        ldd r24, Y+11
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L26
        ldd r25, Y+10
        ldd r24, Y+11
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_1)
        ldi r25, hi8(s_1)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L26:
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        icall
        pop r0
        pop r0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_hello:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, lo8(s_2)
        ldi r25, hi8(s_2)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_0)
        ldi r25, hi8(s_0)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_3)
        ldi r25, hi8(s_3)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_primes:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, lo8(s_4)
        ldi r25, hi8(s_4)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 2
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 100
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
L28:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L30
        ldi r24, 2
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldi r24, 1
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
L31:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L32
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        call rt_div
        movw r24, r26
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L33
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        jmp L32
L33:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        jmp L31
L32:
        ldd r25, Y+5
        ldd r24, Y+6
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L35
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
L35:
L29:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L28
L30:
        call f_nl
        ldi r24, 0
        ldi r25, 0
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_fib:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, lo8(s_5)
        ldi r25, hi8(s_5)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 1
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        ldi r24, 23
        ldi r25, 0
        std Y+9, r25
        std Y+10, r24
L37:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+9
        ldd r24, Y+10
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L39
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+3
        ldd r24, Y+4
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+7
        ldd r24, Y+8
        std Y+3, r25
        std Y+4, r24
L38:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+5, r25
        std Y+6, r24
        jmp L37
L39:
        call f_nl
        ldi r24, 0
        ldi r25, 0
        adiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_total:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 1
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldi r24, 101
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
L40:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L42
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
L41:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        jmp L40
L42:
        ldi r24, lo8(s_6)
        ldi r25, hi8(s_6)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        call f_nl
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_move:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L43
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L43:
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldd r25, Y+10
        ldd r24, Y+11
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        call f_move
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        lds r24, 0x921
        lds r25, 0x922
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x921, r24
        sts 0x922, r25
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+10
        ldd r24, Y+11
        push r24
        push r25
        call f_move
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_hanoi:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, 0
        ldi r25, 0
        sts 0x921, r24
        sts 0x922, r25
        ldi r24, 10
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        call f_move
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_7)
        ldi r25, hi8(s_7)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x921
        lds r25, 0x922
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_8)
        ldi r25, hi8(s_8)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_sort:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 14
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+20
        ldd r24, Y+21
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L45
        ldi r24, lo8(s_9)
        ldi r25, hi8(s_9)
        std Y+20, r25
        std Y+21, r24
L45:
        ldd r25, Y+20
        ldd r24, Y+21
        push r24
        push r25
        call f_length
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 31
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L47
        ldi r24, 31
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
L47:
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+9, r25
        std Y+10, r24
L49:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+9
        ldd r24, Y+10
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L51
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+20
        ldd r24, Y+21
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
L50:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        jmp L49
L51:
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+11, r25
        std Y+12, r24
L52:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L54
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+13, r25
        std Y+14, r24
L55:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L57
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L58
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r31
        pop r30
        std Z+0, r24
L58:
L56:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+5, r25
        std Y+6, r24
        jmp L55
L57:
L53:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        jmp L52
L54:
        ldi r24, lo8(s_10)
        ldi r25, hi8(s_10)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(b_WORK)
        ldi r25, hi8(b_WORK)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_11)
        ldi r25, hi8(s_11)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 14
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 14
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_bits:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 7
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 250
        ldi r25, 255
        std Y+3, r25
        std Y+4, r24
        ldi r24, 12
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        ldi r24, 48
        ldi r25, 117
        std Y+7, r25
        std Y+8, r24
        ldi r24, lo8(s_12)
        ldi r25, hi8(s_12)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 16
        ldi r25, 0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_13)
        ldi r25, hi8(s_13)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_14)
        ldi r25, hi8(s_14)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        call rt_shl
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_15)
        ldi r25, hi8(s_15)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 9
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        pop r23
        pop r22
        call rt_shr
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_16)
        ldi r25, hi8(s_16)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        call rt_div
        movw r24, r22
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_17)
        ldi r25, hi8(s_17)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        call rt_div
        movw r24, r26
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_18)
        ldi r25, hi8(s_18)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_19)
        ldi r25, hi8(s_19)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        com r24
        com r25
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_3)
        ldi r25, hi8(s_3)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_echo:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_listing:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x91f
        lds r25, 0x920
        std Y+5, r25
        std Y+6, r24
L60:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L62
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        ldi r24, lo8(s_20)
        ldi r25, hi8(s_20)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        push r24
        push r25
        call f_pad
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        push r24
        push r25
        call f_pad
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_say
        pop r0
        pop r0
L61:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L60
L62:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_selftest:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, lo8(s_21)
        ldi r25, hi8(s_21)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x91f
        lds r25, 0x920
        std Y+5, r25
        std Y+6, r24
L63:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L65
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L68
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, lo8(s_22)
        ldi r25, hi8(s_22)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L68:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L66
        ldi r24, lo8(s_20)
        ldi r25, hi8(s_20)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        call f_pad
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, lo8(s_23)
        ldi r25, hi8(s_23)
        push r24
        push r25
        call f_run
        pop r0
        pop r0
        pop r0
        pop r0
L66:
L64:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L63
L65:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_readline:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
L69:
        call f___getc
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L71
        jmp L69
L71:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 13
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L73
        jmp L70
L73:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        breq . + 6
        jmp L77
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 127
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L77:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L75
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L78
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+1, r25
        std Y+2, r24
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
L78:
        jmp L69
L75:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L82
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 78
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L82:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L80
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        pop r31
        pop r30
        std Z+0, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
L80:
        jmp L69
L70:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        call f_nl
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_command:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        std Y+1, r25
        std Y+2, r24
L83:
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L85
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L85:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L84
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L83
L84:
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L86
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
L88:
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L89
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L88
L89:
L86:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L90
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L90:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_24)
        ldi r25, hi8(s_24)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L92
        ldi r24, lo8(s_25)
        ldi r25, hi8(s_25)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_26)
        ldi r25, hi8(s_26)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_27)
        ldi r25, hi8(s_27)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_28)
        ldi r25, hi8(s_28)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_29)
        ldi r25, hi8(s_29)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_30)
        ldi r25, hi8(s_30)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L92:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_31)
        ldi r25, hi8(s_31)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L94
        call f_listing
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L94:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_32)
        ldi r25, hi8(s_32)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L96
        call f_selftest
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L96:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_33)
        ldi r25, hi8(s_33)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L98
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L98:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_34)
        ldi r25, hi8(s_34)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        breq . + 6
        jmp L102
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_35)
        ldi r25, hi8(s_35)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
L102:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L100
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_find
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L103
        ldi r24, lo8(s_36)
        ldi r25, hi8(s_36)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L104
L103:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_35)
        ldi r25, hi8(s_35)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L105
        ldi r24, lo8(s_37)
        ldi r25, hi8(s_37)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_38)
        ldi r25, hi8(s_38)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_39)
        ldi r25, hi8(s_39)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L106
L105:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L107
        ldi r24, lo8(s_40)
        ldi r25, hi8(s_40)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L108
L107:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_say
        pop r0
        pop r0
L108:
L106:
L104:
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L100:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        std Y+3, r25
        std Y+4, r24
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_41)
        ldi r25, hi8(s_41)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L109
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+3, r25
        std Y+4, r24
L111:
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L113
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L113:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L112
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L111
L112:
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 32
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L114
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
L114:
L109:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_find
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L116
        ldi r24, lo8(s_42)
        ldi r25, hi8(s_42)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L116:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_run
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_main:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, lo8(s_43)
        ldi r25, hi8(s_43)
        push r24
        push r25
        ldi r24, lo8(s_44)
        ldi r25, hi8(s_44)
        push r24
        push r25
        ldi r24, lo8(s_45)
        ldi r25, hi8(s_45)
        push r24
        push r25
        ldi r24, lo8(s_46)
        ldi r25, hi8(s_46)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_47)
        ldi r25, hi8(s_47)
        push r24
        push r25
        ldi r24, lo8(s_44)
        ldi r25, hi8(s_44)
        push r24
        push r25
        ldi r24, lo8(s_48)
        ldi r25, hi8(s_48)
        push r24
        push r25
        ldi r24, lo8(s_49)
        ldi r25, hi8(s_49)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_50)
        ldi r25, hi8(s_50)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_52)
        ldi r25, hi8(s_52)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_hello))
        ldi r25, hi8(gs(f_hello))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_53)
        ldi r25, hi8(s_53)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_54)
        ldi r25, hi8(s_54)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_primes))
        ldi r25, hi8(gs(f_primes))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_55)
        ldi r25, hi8(s_55)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_56)
        ldi r25, hi8(s_56)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_fib))
        ldi r25, hi8(gs(f_fib))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_57)
        ldi r25, hi8(s_57)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_58)
        ldi r25, hi8(s_58)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_total))
        ldi r25, hi8(gs(f_total))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_59)
        ldi r25, hi8(s_59)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_60)
        ldi r25, hi8(s_60)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_hanoi))
        ldi r25, hi8(gs(f_hanoi))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_61)
        ldi r25, hi8(s_61)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_62)
        ldi r25, hi8(s_62)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_sort))
        ldi r25, hi8(gs(f_sort))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_63)
        ldi r25, hi8(s_63)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_64)
        ldi r25, hi8(s_64)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_bits))
        ldi r25, hi8(gs(f_bits))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_22)
        ldi r25, hi8(s_22)
        push r24
        push r25
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        ldi r24, lo8(s_65)
        ldi r25, hi8(s_65)
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(gs(f_echo))
        ldi r25, hi8(gs(f_echo))
        push r24
        push r25
        call f_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        call f_nl
        ldi r24, lo8(s_66)
        ldi r25, hi8(s_66)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_0)
        ldi r25, hi8(s_0)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_67)
        ldi r25, hi8(s_67)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x91f
        lds r25, 0x920
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_68)
        ldi r25, hi8(s_68)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_selftest
L118:
        ldi r24, lo8(s_69)
        ldi r25, hi8(s_69)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        call f_readline
        call f_command
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L120
        jmp L119
L120:
        jmp L118
L119:
        ldi r24, lo8(s_70)
        ldi r25, hi8(s_70)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp halted
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
rodata:
s_0_in_flash:
        .ascii "AVR (ATmega2560)"; .byte 0
s_1_in_flash:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_2_in_flash:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_3_in_flash:
        .ascii "."; .byte 0
s_4_in_flash:
        .ascii "Primes below 100:"; .byte 0
s_5_in_flash:
        .ascii "Fibonacci:"; .byte 0
s_6_in_flash:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_7_in_flash:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_8_in_flash:
        .ascii " moves."; .byte 0
s_9_in_flash:
        .ascii "functional objects"; .byte 0
s_10_in_flash:
        .ascii "Its letters in order: ["; .byte 0
s_11_in_flash:
        .ascii "]"; .byte 0
s_12_in_flash:
        .ascii "A word of this machine: "; .byte 0
s_13_in_flash:
        .ascii " bits. 7 * -6 = "; .byte 0
s_14_in_flash:
        .ascii ", 1 << 12 = "; .byte 0
s_15_in_flash:
        .ascii ", 30000 >> 3 = "; .byte 0
s_16_in_flash:
        .ascii ", 30000 // 7 = "; .byte 0
s_17_in_flash:
        .ascii ", 30000 % 7 = "; .byte 0
s_18_in_flash:
        .ascii ", 12 ^ 7 = "; .byte 0
s_19_in_flash:
        .ascii ", ~12 = "; .byte 0
s_20_in_flash:
        .ascii "  "; .byte 0
s_21_in_flash:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_22_in_flash:
        .ascii "echo"; .byte 0
s_23_in_flash:
        .byte 0
s_24_in_flash:
        .ascii "help"; .byte 0
s_25_in_flash:
        .ascii "list            the objects of the cabinet"; .byte 0
s_26_in_flash:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_27_in_flash:
        .ascii "meta NAME       its META"; .byte 0
s_28_in_flash:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_29_in_flash:
        .ascii "selftest        every program called"; .byte 0
s_30_in_flash:
        .ascii "off             the machine stops"; .byte 0
s_31_in_flash:
        .ascii "list"; .byte 0
s_32_in_flash:
        .ascii "selftest"; .byte 0
s_33_in_flash:
        .ascii "off"; .byte 0
s_34_in_flash:
        .ascii "show"; .byte 0
s_35_in_flash:
        .ascii "meta"; .byte 0
s_36_in_flash:
        .ascii "No such object in the cabinet."; .byte 0
s_37_in_flash:
        .ascii "name:"; .byte 0
s_38_in_flash:
        .ascii "  type:"; .byte 0
s_39_in_flash:
        .ascii "  what:"; .byte 0
s_40_in_flash:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_41_in_flash:
        .ascii "run"; .byte 0
s_42_in_flash:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_43_in_flash:
        .ascii "readme"; .byte 0
s_44_in_flash:
        .ascii "text"; .byte 0
s_45_in_flash:
        .ascii "what this is"; .byte 0
s_46_in_flash:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_47_in_flash:
        .ascii "rules"; .byte 0
s_48_in_flash:
        .ascii "the rules of the system"; .byte 0
s_49_in_flash:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_50_in_flash:
        .ascii "hello"; .byte 0
s_51_in_flash:
        .ascii "app"; .byte 0
s_52_in_flash:
        .ascii "a greeting"; .byte 0
s_53_in_flash:
        .ascii "primes"; .byte 0
s_54_in_flash:
        .ascii "the primes below 100"; .byte 0
s_55_in_flash:
        .ascii "fib"; .byte 0
s_56_in_flash:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_57_in_flash:
        .ascii "total"; .byte 0
s_58_in_flash:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_59_in_flash:
        .ascii "hanoi"; .byte 0
s_60_in_flash:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_61_in_flash:
        .ascii "sort"; .byte 0
s_62_in_flash:
        .ascii "the letters of a text put in order"; .byte 0
s_63_in_flash:
        .ascii "bits"; .byte 0
s_64_in_flash:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_65_in_flash:
        .ascii "what was typed, said back"; .byte 0
s_66_in_flash:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_67_in_flash:
        .ascii "Cabinet: "; .byte 0
s_68_in_flash:
        .ascii " objects. Type 'help'."; .byte 0
s_69_in_flash:
        .ascii "ninux> "; .byte 0
s_70_in_flash:
        .ascii "The machine stops."; .byte 0

        .bss
