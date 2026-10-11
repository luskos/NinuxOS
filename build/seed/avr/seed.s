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
        ldi r24, 57
        ldi r25, 14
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
        ldi r24, 2
        ldi r25, 0
        sts 0x11a5, r24
        sts 0x11a6, r25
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
f_tm_puts:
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
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_putn:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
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
        jmp L7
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
        call f_tm_putn
        pop r0
        pop r0
L7:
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
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_nl:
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
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_head:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldi r24, 16
        ldi r25, 0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_seal:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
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
        ldd r25, Y+6
        ldd r24, Y+7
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
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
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
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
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
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        push r24
        push r25
        ldi r24, 78
        ldi r25, 91
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_write:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        ldi r24, 78
        ldi r25, 91
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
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
        ldd r25, Y+12
        ldd r24, Y+13
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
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
        ldd r25, Y+10
        ldd r24, Y+11
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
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
        ldd r25, Y+8
        ldd r24, Y+9
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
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
        ldd r25, Y+6
        ldd r24, Y+7
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 78
        ldi r25, 93
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+14
        ldd r24, Y+15
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_fill:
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
        ldd r25, Y+12
        ldd r24, Y+13
        std Y+3, r25
        std Y+4, r24
L9:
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
        jmp L11
        ldd r25, Y+14
        ldd r24, Y+15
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
        ldd r25, Y+10
        ldd r24, Y+11
        pop r31
        pop r30
        std Z+0, r24
L10:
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
        jmp L9
L11:
        ldi r24, 0
        ldi r25, 0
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
f_tm_start:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 15
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 240
        ldi r25, 255
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        sts 0x119b, r24
        sts 0x119c, r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 16
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 240
        ldi r25, 255
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        sts 0x119d, r24
        sts 0x119e, r25
        ldi r24, 0
        ldi r25, 0
        sts 0x119f, r24
        sts 0x11a0, r25
        lds r24, 0x119d
        lds r25, 0x119e
        push r24
        push r25
        ldi r24, 0
        ldi r25, 1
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
        jmp L12
        ldi r24, 0
        ldi r25, 0
        sts 0x119d, r24
        sts 0x119e, r25
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L12:
        lds r24, 0x119b
        lds r25, 0x119c
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
        push r24
        push r25
        ldi r24, 229
        ldi r25, 0
        push r24
        push r25
        call f_tm_fill
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        lds r24, 0x119b
        lds r25, 0x119c
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_write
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
        lds r24, 0x119d
        lds r25, 0x119e
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_inside:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_tm_head
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_holds:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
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
        call f_tm_head
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_sound:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+8
        ldd r24, Y+9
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
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+8
        ldd r24, Y+9
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 78
        ldi r25, 91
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
        breq . + 6
        jmp L16
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 10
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
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L16:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L14
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L14:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_head
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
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
        breq . + 6
        jmp L19
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L19:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L17
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L17:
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
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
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
        jmp L20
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
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 78
        ldi r25, 93
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L20:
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
f_tm_next:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_tm_sound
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
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L23
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 10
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
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L23:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L21
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L21:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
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
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+6, r25
        std Y+7, r24
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L24
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L24:
        ldd r25, Y+6
        ldd r24, Y+7
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_find:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L26:
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+1, r25
        std Y+2, r24
L28:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L29
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L32
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L32:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L30
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L30:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        jmp L28
L29:
        ldi r24, 0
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
f_tm_free:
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
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+3, r25
        std Y+4, r24
L33:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L35
        lds r24, 0x119d
        lds r25, 0x119e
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
L35:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L34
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
        jmp L36
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
L36:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        jmp L33
L34:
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
f_tm_largest:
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
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+3, r25
        std Y+4, r24
L38:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L40
        lds r24, 0x119d
        lds r25, 0x119e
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
L40:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L39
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
        breq . + 6
        jmp L44
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L44:
L43:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L41
        ldd r25, Y+3
        ldd r24, Y+4
        std Y+1, r25
        std Y+2, r24
L41:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        jmp L38
L39:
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
f_tm_may:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        call f_tm_free
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 1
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
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L45:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 16
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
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
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L47
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L47:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        call rt_div
        movw r24, r22
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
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
f_tm_give:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        breq . + 6
        jmp L51
        ldd r25, Y+28
        ldd r24, Y+29
        push r24
        push r25
        ldi r24, 1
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
        breq . + 6
        jmp L51
        ldd r25, Y+30
        ldd r24, Y+31
        push r24
        push r25
        ldi r24, 1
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
        breq . + 6
        jmp L51
        ldd r25, Y+28
        ldd r24, Y+29
        push r24
        push r25
        ldd r25, Y+30
        ldd r24, Y+31
        push r24
        push r25
        call f_tm_may
        pop r0
        pop r0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L51:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L49
        ldi r24, 0
        ldi r25, 0
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L49:
        call f_tm_head
        push r24
        push r25
        ldd r25, Y+28
        ldd r24, Y+29
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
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
        ldi r24, 15
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 240
        ldi r25, 255
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+3, r25
        std Y+4, r24
L52:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L53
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
        jmp L56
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
        ldd r25, Y+1
        ldd r24, Y+2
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
        jmp L56
        ldd r25, Y+22
        ldd r24, Y+23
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
        breq . + 6
        jmp L57
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+22
        ldd r24, Y+23
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L57:
L56:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L54
        jmp L53
L54:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        jmp L52
L53:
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L58
        ldi r24, 0
        ldi r25, 0
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L58:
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
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        call f_tm_head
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
        ldi r24, 16
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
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
        jmp L60
        ldd r25, Y+5
        ldd r24, Y+6
        std Y+1, r25
        std Y+2, r24
L60:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_head
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+9, r25
        std Y+10, r24
        ldi r24, 0
        ldi r25, 0
        std Y+11, r25
        std Y+12, r24
        ldi r24, 0
        ldi r25, 0
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+9
        ldd r24, Y+10
        std Y+15, r25
        std Y+16, r24
L62:
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldd r25, Y+15
        ldd r24, Y+16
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
        jmp L64
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 229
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
        jmp L65
        ldi r24, 1
        ldi r25, 0
        std Y+11, r25
        std Y+12, r24
L65:
L63:
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+13, r25
        std Y+14, r24
        jmp L62
L64:
        ldd r25, Y+11
        ldd r24, Y+12
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L67
        lds r24, 0x119f
        lds r25, 0x11a0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x119f, r24
        sts 0x11a0, r25
        ldi r24, lo8(s_1)
        ldi r25, hi8(s_1)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
L67:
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
        jmp L69
        ldd r25, Y+3
        ldd r24, Y+4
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
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_write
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
L69:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+30
        ldd r24, Y+31
        push r24
        push r25
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+24
        ldd r24, Y+25
        push r24
        push r25
        call f_tm_write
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
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_head
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_fill
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_tm_take:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+16
        ldd r24, Y+17
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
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
        breq . + 6
        jmp L73
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+16
        ldd r24, Y+17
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
        breq . + 6
        jmp L73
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
L73:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L71
        ldi r24, 0
        ldi r25, 0
        adiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L71:
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+3, r25
        std Y+4, r24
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L76
        ldd r25, Y+7
        ldd r24, Y+8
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
        jmp L76
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_tm_sound
        pop r0
        pop r0
L76:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L74
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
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
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+5, r25
        std Y+6, r24
L74:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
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
        jmp L79
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 78
        ldi r25, 93
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L79:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L77
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L82
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        call f_tm_sound
        pop r0
        pop r0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L82
        ldd r25, Y+9
        ldd r24, Y+10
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
L82:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L80
        ldd r25, Y+9
        ldd r24, Y+10
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+9
        ldd r24, Y+10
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
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+5, r25
        std Y+6, r24
L80:
L77:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 229
        ldi r25, 0
        push r24
        push r25
        call f_tm_fill
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_write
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
        ldi r24, 1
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
f_tm_hand:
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
        call f_tm_find
        pop r0
        pop r0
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
        breq . + 6
        jmp L85
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+10
        ldd r24, Y+11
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
        breq . + 6
        jmp L85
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
        breq . + 6
        jmp L85
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L85:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L83
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L83:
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
        ldd r25, Y+8
        ldd r24, Y+9
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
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
f_tm_lock:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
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
        breq . + 6
        jmp L88
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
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
        breq . + 6
        jmp L88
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L88:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L86
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L86:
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
        ldi r24, 3
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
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
f_tm_whose:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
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
        jmp L89
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L89:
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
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
f_tm_off:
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
L91:
        ldd r25, Y+3
        ldd r24, Y+4
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L93
        lds r24, 0x119d
        lds r25, 0x119e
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
L93:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L92
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+5, r25
        std Y+6, r24
L94:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L95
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
        ldd r25, Y+14
        ldd r24, Y+15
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
        jmp L98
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
        breq . + 6
        jmp L99
        ldd r25, Y+5
        ldd r24, Y+6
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
        ldd r25, Y+12
        ldd r24, Y+13
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L99:
L98:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L96
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        call f_tm_take
        pop r0
        pop r0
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
        ldi r24, 1
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        jmp L95
L96:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        jmp L94
L95:
        jmp L91
L92:
        ldd r25, Y+1
        ldd r24, Y+2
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
f_tm_leave:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 2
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
        jmp L100
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L100:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_off
        pop r0
        pop r0
        pop r0
        pop r0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_end_call:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 2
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
        jmp L102
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L102:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_tm_off
        pop r0
        pop r0
        pop r0
        pop r0
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_tm_list:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L104
        ldi r24, lo8(s_2)
        ldi r25, hi8(s_2)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L104:
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+1, r25
        std Y+2, r24
L106:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L107
        ldi r24, lo8(s_3)
        ldi r25, hi8(s_3)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        call f_tm_putn
        pop r0
        pop r0
        ldi r24, lo8(s_4)
        ldi r25, hi8(s_4)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_tm_putn
        pop r0
        pop r0
        ldi r24, lo8(s_5)
        ldi r25, hi8(s_5)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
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
        jmp L108
        ldi r24, lo8(s_6)
        ldi r25, hi8(s_6)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        jmp L109
L108:
        ldi r24, lo8(s_7)
        ldi r25, hi8(s_7)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_tm_putn
        pop r0
        pop r0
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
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
        jmp L110
        ldi r24, lo8(s_8)
        ldi r25, hi8(s_8)
        jmp L111
L110:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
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
        jmp L112
        ldi r24, lo8(s_9)
        ldi r25, hi8(s_9)
        jmp L113
L112:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 3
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
        ldi r24, lo8(s_10)
        ldi r25, hi8(s_10)
        jmp L115
L114:
        ldi r24, lo8(s_11)
        ldi r25, hi8(s_11)
L115:
L113:
L111:
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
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
        ldi r24, lo8(s_12)
        ldi r25, hi8(s_12)
        jmp L117
L116:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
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
        jmp L118
        ldi r24, lo8(s_13)
        ldi r25, hi8(s_13)
        jmp L119
L118:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 3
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
        ldi r24, lo8(s_14)
        ldi r25, hi8(s_14)
        jmp L121
L120:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 4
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
        jmp L122
        ldi r24, lo8(s_15)
        ldi r25, hi8(s_15)
        jmp L123
L122:
        ldi r24, lo8(s_16)
        ldi r25, hi8(s_16)
L123:
L121:
L119:
L117:
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
L109:
        call f_tm_nl
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        jmp L106
L107:
        ldi r24, 0
        ldi r25, 0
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
f_tm_check:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        lds r24, 0x119b
        lds r25, 0x119c
        std Y+5, r25
        std Y+6, r24
L124:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L126
        lds r24, 0x119d
        lds r25, 0x119e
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
L126:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L125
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
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_sound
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
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L127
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
        ldi r24, lo8(s_17)
        ldi r25, hi8(s_17)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        call f_tm_putn
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 78
        ldi r25, 91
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
        breq . + 6
        jmp L131
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 10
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
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_seal
        pop r0
        pop r0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L131:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L129
        ldi r24, lo8(s_18)
        ldi r25, hi8(s_18)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L129:
        ldi r24, lo8(s_19)
        ldi r25, hi8(s_19)
        push r24
        push r25
        call f_tm_puts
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
        call f_tm_putn
        pop r0
        pop r0
        ldi r24, lo8(s_20)
        ldi r25, hi8(s_20)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
        jmp L128
L127:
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
        jmp L132
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        std Y+11, r25
        std Y+12, r24
        ldi r24, 0
        ldi r25, 0
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+11
        ldd r24, Y+12
        std Y+15, r25
        std Y+16, r24
L134:
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldd r25, Y+15
        ldd r24, Y+16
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
        jmp L136
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 229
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
        jmp L137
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
        ldi r24, lo8(s_21)
        ldi r25, hi8(s_21)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        lds r24, 0x119b
        lds r25, 0x119c
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        call f_tm_putn
        pop r0
        pop r0
        ldi r24, lo8(s_22)
        ldi r25, hi8(s_22)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
        jmp L136
L137:
L135:
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+13, r25
        std Y+14, r24
        jmp L134
L136:
L132:
L128:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_next
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        jmp L124
L125:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L139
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
        ldi r24, lo8(s_23)
        ldi r25, hi8(s_23)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        call f_tm_nl
L139:
        ldd r25, Y+1
        ldd r24, Y+2
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 16
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_puts:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
L141:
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
        jmp L142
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
        jmp L141
L142:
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
        jmp L143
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
L143:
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
        jmp L145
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
L145:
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
L147:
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
        jmp L149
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
L149:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L148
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
        jmp L147
L148:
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
L150:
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
        jmp L151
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
        jmp L150
L151:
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
L152:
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
        jmp L154
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
L153:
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
        jmp L152
L154:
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
        lds r24, 0x11a1
        lds r25, 0x11a2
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
        jmp L155
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L155:
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        lds r24, 0x11a1
        lds r25, 0x11a2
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
        lds r24, 0x11a1
        lds r25, 0x11a2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x11a1, r24
        sts 0x11a2, r25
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
        lds r24, 0x11a1
        lds r25, 0x11a2
        std Y+5, r25
        std Y+6, r24
L157:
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
        jmp L159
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
        jmp L160
        ldd r25, Y+3
        ldd r24, Y+4
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L160:
L158:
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
        jmp L157
L159:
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
        jmp L162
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
        ldi r24, lo8(s_24)
        ldi r25, hi8(s_24)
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
L162:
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
        ldi r24, lo8(s_25)
        ldi r25, hi8(s_25)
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
        ldi r24, lo8(s_22)
        ldi r25, hi8(s_22)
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
        ldi r24, lo8(s_26)
        ldi r25, hi8(s_26)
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
L164:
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
        jmp L166
        ldi r24, 2
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldi r24, 1
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
L167:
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
        jmp L168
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
        jmp L169
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        jmp L168
L169:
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
        jmp L167
L168:
        ldd r25, Y+5
        ldd r24, Y+6
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L171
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
L171:
L165:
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
        jmp L164
L166:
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
        ldi r24, lo8(s_27)
        ldi r25, hi8(s_27)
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
L173:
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
        jmp L175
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
L174:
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
        jmp L173
L175:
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
L176:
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
        jmp L178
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
L177:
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
        jmp L176
L178:
        ldi r24, lo8(s_28)
        ldi r25, hi8(s_28)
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
        jmp L179
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L179:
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
        lds r24, 0x11a3
        lds r25, 0x11a4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x11a3, r24
        sts 0x11a4, r25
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
        sts 0x11a3, r24
        sts 0x11a4, r25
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
        ldi r24, lo8(s_29)
        ldi r25, hi8(s_29)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x11a3
        lds r25, 0x11a4
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_30)
        ldi r25, hi8(s_30)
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
        jmp L181
        ldi r24, lo8(s_31)
        ldi r25, hi8(s_31)
        std Y+20, r25
        std Y+21, r24
L181:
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
        jmp L183
        ldi r24, 31
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
L183:
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+9, r25
        std Y+10, r24
L185:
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
        jmp L187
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
L186:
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
        jmp L185
L187:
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
L188:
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
        jmp L190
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
L191:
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
        jmp L193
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
        jmp L194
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
L194:
L192:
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
        jmp L191
L193:
L189:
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
        jmp L188
L190:
        ldi r24, lo8(s_32)
        ldi r25, hi8(s_32)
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
        ldi r24, lo8(s_33)
        ldi r25, hi8(s_33)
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
        ldi r24, lo8(s_34)
        ldi r25, hi8(s_34)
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
        ldi r24, lo8(s_35)
        ldi r25, hi8(s_35)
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
        ldi r24, lo8(s_36)
        ldi r25, hi8(s_36)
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
        ldi r24, lo8(s_37)
        ldi r25, hi8(s_37)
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
        ldi r24, lo8(s_38)
        ldi r25, hi8(s_38)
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
        ldi r24, lo8(s_39)
        ldi r25, hi8(s_39)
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
        ldi r24, lo8(s_40)
        ldi r25, hi8(s_40)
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
        ldi r24, lo8(s_41)
        ldi r25, hi8(s_41)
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
        ldi r24, lo8(s_22)
        ldi r25, hi8(s_22)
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
f_room:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L196
        ldi r24, lo8(s_42)
        ldi r25, hi8(s_42)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L196:
        call f_tm_largest
        std Y+1, r25
        std Y+2, r24
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L198
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        lds r24, 0x11a5
        lds r25, 0x11a6
        push r24
        push r25
        call f_tm_may
        pop r0
        pop r0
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
        jmp L200
        lds r24, 0x11a5
        lds r25, 0x11a6
        push r24
        push r25
        call f_tm_may
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
L200:
L198:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 64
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
        jmp L202
        ldi r24, lo8(s_43)
        ldi r25, hi8(s_43)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L202:
        ldi r24, lo8(s_44)
        ldi r25, hi8(s_44)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_45)
        ldi r25, hi8(s_45)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_46)
        ldi r25, hi8(s_46)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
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
f_hexin:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
L204:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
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
        jmp L205
        call f___getc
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
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L206
        jmp L204
L206:
        ldi r24, 255
        ldi r25, 255
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 48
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
        jmp L210
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 57
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
L210:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L208
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 48
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+7, r25
        std Y+8, r24
        jmp L209
L208:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 97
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
        jmp L213
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 102
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
L213:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L211
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 87
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+7, r25
        std Y+8, r24
        jmp L212
L211:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 65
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
        jmp L216
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 70
        ldi r25, 0
        pop r23
        pop r22
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
L216:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L214
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 55
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+7, r25
        std Y+8, r24
        jmp L215
L214:
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 46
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
        jmp L217
        ldi r24, 255
        ldi r25, 255
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L217:
L215:
L212:
L209:
        ldd r25, Y+7
        ldd r24, Y+8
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L219
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 16
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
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
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+3, r25
        std Y+4, r24
L219:
        jmp L204
L205:
        ldd r25, Y+1
        ldd r24, Y+2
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
f_load:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L221
        call f_room
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L221:
        ldi r24, 24
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, lo8(s_47)
        ldi r25, hi8(s_47)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
L223:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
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
        jmp L224
        call f_hexin
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+13
        ldd r24, Y+14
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
        jmp L225
        ldi r24, lo8(s_48)
        ldi r25, hi8(s_48)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L225:
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        ldd r25, Y+13
        ldd r24, Y+14
        pop r31
        pop r30
        std Z+0, r24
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
        jmp L223
L224:
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+5, r25
        std Y+6, r24
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        ldi r24, 4
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+7, r25
        std Y+8, r24
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 79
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
        jmp L227
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        push r24
        push r25
        ldi r24, 77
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
        jmp L227
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        ldi r25, 0
        push r24
        push r25
        ldi r24, 83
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
        jmp L227
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 65
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        breq . + 4
        ldi r24, 0
L227:
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L228
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        ldi r25, 0
        push r24
        push r25
        ldi r24, 2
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
        jmp L228
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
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
        jmp L228
        ldd r25, Y+7
        ldd r24, Y+8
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L228
        lds r24, 0x11a1
        lds r25, 0x11a2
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
        brlt . + 4
        ldi r24, 0
L228:
        std Y+9, r25
        std Y+10, r24
        ldi r24, 0
        ldi r25, 0
        std Y+11, r25
        std Y+12, r24
        ldd r25, Y+9
        ldd r24, Y+10
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L229
        lds r24, 0x11a5
        lds r25, 0x11a6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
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
        call f_tm_give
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
        std Y+11, r25
        std Y+12, r24
L229:
        ldd r25, Y+11
        ldd r24, Y+12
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
        jmp L231
        ldi r24, 0
        ldi r25, 0
        std Y+15, r25
        std Y+16, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+17, r25
        std Y+18, r24
L233:
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldd r25, Y+17
        ldd r24, Y+18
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
        jmp L235
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldd r25, Y+15
        ldd r24, Y+16
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, lo8(b_HEADBUF)
        ldi r25, hi8(b_HEADBUF)
        push r24
        push r25
        ldd r25, Y+15
        ldd r24, Y+16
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
L234:
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+15, r25
        std Y+16, r24
        jmp L233
L235:
L231:
L236:
        call f_hexin
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+13
        ldd r24, Y+14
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
        jmp L238
        jmp L237
L238:
        ldd r25, Y+11
        ldd r24, Y+12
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
        jmp L242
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
L242:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L240
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldd r25, Y+13
        ldd r24, Y+14
        pop r31
        pop r30
        std Z+0, r24
L240:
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
        jmp L236
L237:
        ldd r25, Y+11
        ldd r24, Y+12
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
        breq . + 6
        jmp L245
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
        brne . + 4
        ldi r24, 0
L245:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L243
        ldd r25, Y+11
        ldd r24, Y+12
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
        jmp L246
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        call f_tm_take
        pop r0
        pop r0
L246:
        ldi r24, lo8(s_49)
        ldi r25, hi8(s_49)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L243:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        call f_tm_lock
        pop r0
        pop r0
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldi r24, 10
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
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldi r24, 12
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
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldi r24, 14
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
        ldd r25, Y+11
        ldd r24, Y+12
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
        lds r24, 0x11a5
        lds r25, 0x11a6
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x11a5, r24
        sts 0x11a6, r25
        ldi r24, lo8(s_50)
        ldi r25, hi8(s_50)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+11
        ldd r24, Y+12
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
        call f_puts
        pop r0
        pop r0
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_52)
        ldi r25, hi8(s_52)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_drop:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+16
        ldd r24, Y+17
        push r24
        push r25
        call f_find
        pop r0
        pop r0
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
        jmp L248
        ldi r24, lo8(s_53)
        ldi r25, hi8(s_53)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L248:
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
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
        jmp L250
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_tm_whose
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
L250:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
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
        jmp L252
        ldi r24, lo8(s_54)
        ldi r25, hi8(s_54)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 10
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L252:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_leave
        pop r0
        pop r0
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        lds r24, 0x11a1
        lds r25, 0x11a2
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
        std Y+5, r25
        std Y+6, r24
L254:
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L255
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldi r24, 5
        ldi r25, 0
        std Y+9, r25
        std Y+10, r24
L256:
        ldd r25, Y+7
        ldd r24, Y+8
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
        jmp L258
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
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
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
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
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L257:
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+7, r25
        std Y+8, r24
        jmp L256
L258:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+1, r25
        std Y+2, r24
        jmp L254
L255:
        lds r24, 0x11a1
        lds r25, 0x11a2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        sts 0x11a1, r24
        sts 0x11a2, r25
        ldi r24, lo8(s_55)
        ldi r25, hi8(s_55)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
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
f_trial:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 12
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x119d
        lds r25, 0x119e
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
        jmp L259
        ldi r24, lo8(s_56)
        ldi r25, hi8(s_56)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 12
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L259:
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 100
        ldi r25, 0
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_give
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
        std Y+1, r25
        std Y+2, r24
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 232
        ldi r25, 3
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_give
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
        std Y+3, r25
        std Y+4, r24
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        ldi r24, 64
        ldi r25, 0
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_give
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
        std Y+5, r25
        std Y+6, r24
        ldi r24, lo8(s_57)
        ldi r25, hi8(s_57)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_tm_list
        ldi r24, lo8(s_58)
        ldi r25, hi8(s_58)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        call f_tm_whose
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_59)
        ldi r25, hi8(s_59)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 9
        ldi r25, 0
        push r24
        push r25
        call f_tm_hand
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_tm_whose
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_60)
        ldi r25, hi8(s_60)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_61)
        ldi r25, hi8(s_61)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_tm_free
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_tm_give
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
        jmp L261
        ldi r24, lo8(s_62)
        ldi r25, hi8(s_62)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L262
L261:
        ldi r24, lo8(s_63)
        ldi r25, hi8(s_63)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
L262:
        ldi r24, lo8(s_64)
        ldi r25, hi8(s_64)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_tm_end_call
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_65)
        ldi r25, hi8(s_65)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_66)
        ldi r25, hi8(s_66)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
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
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+9, r25
        std Y+10, r24
        call f_tm_largest
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldi r24, 40
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+11, r25
        std Y+12, r24
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        call f_tm_check
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_67)
        ldi r25, hi8(s_67)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        ldi r24, 78
        ldi r25, 93
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 229
        ldi r25, 0
        pop r31
        pop r30
        std Z+0, r24
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_tm_leave
        pop r0
        pop r0
        ldi r24, 9
        ldi r25, 0
        push r24
        push r25
        call f_tm_leave
        pop r0
        pop r0
        ldi r24, lo8(s_68)
        ldi r25, hi8(s_68)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        call f_tm_check
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_69)
        ldi r25, hi8(s_69)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_tm_list
        ldi r24, 0
        ldi r25, 0
        adiw r28, 12
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 12
        out 0x3e, r29
        out 0x3d, r28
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
        lds r24, 0x11a1
        lds r25, 0x11a2
        std Y+5, r25
        std Y+6, r24
L263:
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
        jmp L265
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
        ldi r24, lo8(s_70)
        ldi r25, hi8(s_70)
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
L264:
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
        jmp L263
L265:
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
        ldi r24, lo8(s_71)
        ldi r25, hi8(s_71)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x11a1
        lds r25, 0x11a2
        std Y+5, r25
        std Y+6, r24
L266:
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
        jmp L268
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
        jmp L271
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, lo8(s_72)
        ldi r25, hi8(s_72)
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
L271:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L269
        ldi r24, lo8(s_70)
        ldi r25, hi8(s_70)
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
        ldi r24, lo8(s_73)
        ldi r25, hi8(s_73)
        push r24
        push r25
        call f_run
        pop r0
        pop r0
        pop r0
        pop r0
L269:
L267:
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
        jmp L266
L268:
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
L272:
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
        jmp L274
        jmp L272
L274:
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
        jmp L276
        jmp L273
L276:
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
        jmp L280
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
L280:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L278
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
        jmp L281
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
L281:
        jmp L272
L278:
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
        jmp L285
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
L285:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L283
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
L283:
        jmp L272
L273:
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
L286:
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
        jmp L288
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
L288:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L287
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
        jmp L286
L287:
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
        jmp L289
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
L291:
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
        jmp L292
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
        jmp L291
L292:
L289:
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
        jmp L293
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L293:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_74)
        ldi r25, hi8(s_74)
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
        jmp L295
        ldi r24, lo8(s_75)
        ldi r25, hi8(s_75)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_76)
        ldi r25, hi8(s_76)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_77)
        ldi r25, hi8(s_77)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_78)
        ldi r25, hi8(s_78)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_79)
        ldi r25, hi8(s_79)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_80)
        ldi r25, hi8(s_80)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_81)
        ldi r25, hi8(s_81)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_82)
        ldi r25, hi8(s_82)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_83)
        ldi r25, hi8(s_83)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_84)
        ldi r25, hi8(s_84)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_85)
        ldi r25, hi8(s_85)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_86)
        ldi r25, hi8(s_86)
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
L295:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_87)
        ldi r25, hi8(s_87)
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
        jmp L297
        call f_listing
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L297:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_88)
        ldi r25, hi8(s_88)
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
        jmp L299
        call f_selftest
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L299:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_89)
        ldi r25, hi8(s_89)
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
        jmp L301
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L301:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_90)
        ldi r25, hi8(s_90)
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
        jmp L303
        call f_room
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L303:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_91)
        ldi r25, hi8(s_91)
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
        jmp L305
        call f_load
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L305:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_92)
        ldi r25, hi8(s_92)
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
        jmp L307
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_drop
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
L307:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_93)
        ldi r25, hi8(s_93)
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
        jmp L309
        call f_tm_list
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L309:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_94)
        ldi r25, hi8(s_94)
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
        jmp L311
        call f_tm_check
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_95)
        ldi r25, hi8(s_95)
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
L311:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_96)
        ldi r25, hi8(s_96)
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
        jmp L313
        call f_trial
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L313:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_97)
        ldi r25, hi8(s_97)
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
        jmp L317
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_98)
        ldi r25, hi8(s_98)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
L317:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L315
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
        jmp L318
        ldi r24, lo8(s_53)
        ldi r25, hi8(s_53)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L319
L318:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_98)
        ldi r25, hi8(s_98)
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
        jmp L320
        ldi r24, lo8(s_99)
        ldi r25, hi8(s_99)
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
        ldi r24, lo8(s_100)
        ldi r25, hi8(s_100)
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
        ldi r24, lo8(s_101)
        ldi r25, hi8(s_101)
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
        jmp L321
L320:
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
        jmp L322
        ldi r24, lo8(s_102)
        ldi r25, hi8(s_102)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L323
L322:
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
L323:
L321:
L319:
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L315:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        std Y+3, r25
        std Y+4, r24
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_103)
        ldi r25, hi8(s_103)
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
        jmp L324
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+3, r25
        std Y+4, r24
L326:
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
        jmp L328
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
L328:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L327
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
        jmp L326
L327:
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
        jmp L329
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
L329:
L324:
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
        jmp L331
        ldi r24, lo8(s_104)
        ldi r25, hi8(s_104)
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
L331:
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
        ldi r24, lo8(s_105)
        ldi r25, hi8(s_105)
        push r24
        push r25
        ldi r24, lo8(s_106)
        ldi r25, hi8(s_106)
        push r24
        push r25
        ldi r24, lo8(s_107)
        ldi r25, hi8(s_107)
        push r24
        push r25
        ldi r24, lo8(s_108)
        ldi r25, hi8(s_108)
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
        ldi r24, lo8(s_109)
        ldi r25, hi8(s_109)
        push r24
        push r25
        ldi r24, lo8(s_106)
        ldi r25, hi8(s_106)
        push r24
        push r25
        ldi r24, lo8(s_110)
        ldi r25, hi8(s_110)
        push r24
        push r25
        ldi r24, lo8(s_111)
        ldi r25, hi8(s_111)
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
        ldi r24, lo8(s_112)
        ldi r25, hi8(s_112)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_114)
        ldi r25, hi8(s_114)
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
        ldi r24, lo8(s_115)
        ldi r25, hi8(s_115)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_116)
        ldi r25, hi8(s_116)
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
        ldi r24, lo8(s_117)
        ldi r25, hi8(s_117)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_118)
        ldi r25, hi8(s_118)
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
        ldi r24, lo8(s_119)
        ldi r25, hi8(s_119)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_120)
        ldi r25, hi8(s_120)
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
        ldi r24, lo8(s_121)
        ldi r25, hi8(s_121)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_122)
        ldi r25, hi8(s_122)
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
        ldi r24, lo8(s_123)
        ldi r25, hi8(s_123)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_124)
        ldi r25, hi8(s_124)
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
        ldi r24, lo8(s_125)
        ldi r25, hi8(s_125)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_126)
        ldi r25, hi8(s_126)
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
        ldi r24, lo8(s_72)
        ldi r25, hi8(s_72)
        push r24
        push r25
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        ldi r24, lo8(s_127)
        ldi r25, hi8(s_127)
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
        ldi r24, lo8(b_SLOTS)
        ldi r25, hi8(b_SLOTS)
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        call f_tm_start
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_128)
        ldi r25, hi8(s_128)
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
        ldi r24, lo8(s_129)
        ldi r25, hi8(s_129)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x11a1
        lds r25, 0x11a2
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_130)
        ldi r25, hi8(s_130)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_131)
        ldi r25, hi8(s_131)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x119d
        lds r25, 0x119e
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_132)
        ldi r25, hi8(s_132)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_selftest
L333:
        ldi r24, lo8(s_133)
        ldi r25, hi8(s_133)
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
        jmp L335
        jmp L334
L335:
        jmp L333
L334:
        ldi r24, lo8(s_134)
        ldi r25, hi8(s_134)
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
        .ascii "Trainman: memory nobody had was written to; the bank is cleared and given."; .byte 0
s_2_in_flash:
        .ascii "  Trainman has no memory to give on this machine."; .byte 0
s_3_in_flash:
        .ascii "  at "; .byte 0
s_4_in_flash:
        .ascii ": "; .byte 0
s_5_in_flash:
        .ascii " bytes, "; .byte 0
s_6_in_flash:
        .ascii "nobody's"; .byte 0
s_7_in_flash:
        .ascii "owner "; .byte 0
s_8_in_flash:
        .ascii ", code"; .byte 0
s_9_in_flash:
        .ascii ", data"; .byte 0
s_10_in_flash:
        .ascii ", code locked"; .byte 0
s_11_in_flash:
        .ascii ", ?"; .byte 0
s_12_in_flash:
        .ascii ", to the end of the call"; .byte 0
s_13_in_flash:
        .ascii ", to the end of the program"; .byte 0
s_14_in_flash:
        .ascii ", until given back"; .byte 0
s_15_in_flash:
        .ascii ", for good"; .byte 0
s_16_in_flash:
        .ascii ", no ticket"; .byte 0
s_17_in_flash:
        .ascii "  the bank at "; .byte 0
s_18_in_flash:
        .ascii ": its head was written over - the row cannot be walked past it."; .byte 0
s_19_in_flash:
        .ascii ": its end was written over (owner "; .byte 0
s_20_in_flash:
        .ascii " ran past what he was given)."; .byte 0
s_21_in_flash:
        .ascii "  memory nobody has was written to, at "; .byte 0
s_22_in_flash:
        .ascii "."; .byte 0
s_23_in_flash:
        .ascii "  the banks do not add up to the memory taken."; .byte 0
s_24_in_flash:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_25_in_flash:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_26_in_flash:
        .ascii "Primes below 100:"; .byte 0
s_27_in_flash:
        .ascii "Fibonacci:"; .byte 0
s_28_in_flash:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_29_in_flash:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_30_in_flash:
        .ascii " moves."; .byte 0
s_31_in_flash:
        .ascii "functional objects"; .byte 0
s_32_in_flash:
        .ascii "Its letters in order: ["; .byte 0
s_33_in_flash:
        .ascii "]"; .byte 0
s_34_in_flash:
        .ascii "A word of this machine: "; .byte 0
s_35_in_flash:
        .ascii " bits. 7 * -6 = "; .byte 0
s_36_in_flash:
        .ascii ", 1 << 12 = "; .byte 0
s_37_in_flash:
        .ascii ", 30000 >> 3 = "; .byte 0
s_38_in_flash:
        .ascii ", 30000 // 7 = "; .byte 0
s_39_in_flash:
        .ascii ", 30000 % 7 = "; .byte 0
s_40_in_flash:
        .ascii ", 12 ^ 7 = "; .byte 0
s_41_in_flash:
        .ascii ", ~12 = "; .byte 0
s_42_in_flash:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_43_in_flash:
        .ascii "Trainman has no bank to give now."; .byte 0
s_44_in_flash:
        .ascii "An object that comes now is to lie at "; .byte 0
s_45_in_flash:
        .ascii "; "; .byte 0
s_46_in_flash:
        .ascii " bytes are free."; .byte 0
s_47_in_flash:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_48_in_flash:
        .ascii "That was too short to be an object."; .byte 0
s_49_in_flash:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_50_in_flash:
        .ascii "Taken into the cabinet: "; .byte 0
s_51_in_flash:
        .ascii ", "; .byte 0
s_52_in_flash:
        .ascii " bytes."; .byte 0
s_53_in_flash:
        .ascii "No such object in the cabinet."; .byte 0
s_54_in_flash:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_55_in_flash:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_56_in_flash:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_57_in_flash:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_58_in_flash:
        .ascii "An address inside the second is owner "; .byte 0
s_59_in_flash:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_60_in_flash:
        .ascii "'s."; .byte 0
s_61_in_flash:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_62_in_flash:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_63_in_flash:
        .ascii "GIVEN - that is wrong."; .byte 0
s_64_in_flash:
        .ascii "The call of owner 7 ends: "; .byte 0
s_65_in_flash:
        .ascii " bank comes back."; .byte 0
s_66_in_flash:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_67_in_flash:
        .ascii " faults found."; .byte 0
s_68_in_flash:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_69_in_flash:
        .ascii " faults. The row now:"; .byte 0
s_70_in_flash:
        .ascii "  "; .byte 0
s_71_in_flash:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_72_in_flash:
        .ascii "echo"; .byte 0
s_73_in_flash:
        .byte 0
s_74_in_flash:
        .ascii "help"; .byte 0
s_75_in_flash:
        .ascii "list            the objects of the cabinet"; .byte 0
s_76_in_flash:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_77_in_flash:
        .ascii "meta NAME       its META"; .byte 0
s_78_in_flash:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_79_in_flash:
        .ascii "selftest        every program called"; .byte 0
s_80_in_flash:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_81_in_flash:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_82_in_flash:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_83_in_flash:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_84_in_flash:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_85_in_flash:
        .ascii "trainman        the conductor tried"; .byte 0
s_86_in_flash:
        .ascii "off             the machine stops"; .byte 0
s_87_in_flash:
        .ascii "list"; .byte 0
s_88_in_flash:
        .ascii "selftest"; .byte 0
s_89_in_flash:
        .ascii "off"; .byte 0
s_90_in_flash:
        .ascii "room"; .byte 0
s_91_in_flash:
        .ascii "load"; .byte 0
s_92_in_flash:
        .ascii "drop"; .byte 0
s_93_in_flash:
        .ascii "banks"; .byte 0
s_94_in_flash:
        .ascii "check"; .byte 0
s_95_in_flash:
        .ascii " faults in the row of banks."; .byte 0
s_96_in_flash:
        .ascii "trainman"; .byte 0
s_97_in_flash:
        .ascii "show"; .byte 0
s_98_in_flash:
        .ascii "meta"; .byte 0
s_99_in_flash:
        .ascii "name:"; .byte 0
s_100_in_flash:
        .ascii "  type:"; .byte 0
s_101_in_flash:
        .ascii "  what:"; .byte 0
s_102_in_flash:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_103_in_flash:
        .ascii "run"; .byte 0
s_104_in_flash:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_105_in_flash:
        .ascii "readme"; .byte 0
s_106_in_flash:
        .ascii "text"; .byte 0
s_107_in_flash:
        .ascii "what this is"; .byte 0
s_108_in_flash:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_109_in_flash:
        .ascii "rules"; .byte 0
s_110_in_flash:
        .ascii "the rules of the system"; .byte 0
s_111_in_flash:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_112_in_flash:
        .ascii "hello"; .byte 0
s_113_in_flash:
        .ascii "app"; .byte 0
s_114_in_flash:
        .ascii "a greeting"; .byte 0
s_115_in_flash:
        .ascii "primes"; .byte 0
s_116_in_flash:
        .ascii "the primes below 100"; .byte 0
s_117_in_flash:
        .ascii "fib"; .byte 0
s_118_in_flash:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_119_in_flash:
        .ascii "total"; .byte 0
s_120_in_flash:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_121_in_flash:
        .ascii "hanoi"; .byte 0
s_122_in_flash:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_123_in_flash:
        .ascii "sort"; .byte 0
s_124_in_flash:
        .ascii "the letters of a text put in order"; .byte 0
s_125_in_flash:
        .ascii "bits"; .byte 0
s_126_in_flash:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_127_in_flash:
        .ascii "what was typed, said back"; .byte 0
s_128_in_flash:
        .ascii "NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_129_in_flash:
        .ascii "Cabinet: "; .byte 0
s_130_in_flash:
        .ascii " objects. Type 'help'."; .byte 0
s_131_in_flash:
        .ascii "Trainman holds "; .byte 0
s_132_in_flash:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_133_in_flash:
        .ascii "ninux> "; .byte 0
s_134_in_flash:
        .ascii "The machine stops."; .byte 0

        .bss
