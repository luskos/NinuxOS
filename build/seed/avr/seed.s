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
        ldi r24, 106
        ldi r25, 17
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
        sts 0x14d8, r24
        sts 0x14d9, r25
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
        sts 0x14cc, r24
        sts 0x14cd, r25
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
        sts 0x14ce, r24
        sts 0x14cf, r25
        ldi r24, 0
        ldi r25, 0
        sts 0x14d0, r24
        sts 0x14d1, r25
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        sts 0x14ce, r24
        sts 0x14cf, r25
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L12:
        lds r24, 0x14cc
        lds r25, 0x14cd
        push r24
        push r25
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
        push r24
        push r25
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14ce
        lds r25, 0x14cf
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14d0
        lds r25, 0x14d1
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x14d0, r24
        sts 0x14d1, r25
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
        lds r24, 0x14cc
        lds r25, 0x14cd
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        push r24
        push r25
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14cc
        lds r25, 0x14cd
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
f_vt_at:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 5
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
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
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
f_vt_new:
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
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldi r24, 5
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
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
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
        jmp L141
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L141:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 86
        ldi r25, 123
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
        ldi r24, 4
        ldi r25, 0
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
        std Z+1, r25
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
f_vt_set:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+16
        ldd r24, Y+17
        push r24
        push r25
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+1
        ldd r24, Y+2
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
        ldi r24, 2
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
        ldd r25, Y+14
        ldd r24, Y+15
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
f_vt_put:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+10
        ldd r24, Y+11
        push r24
        push r25
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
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
        ldd r25, Y+6
        ldd r24, Y+7
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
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
f_vt_get:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        ldd r25, Y+8
        ldd r24, Y+9
        push r24
        push r25
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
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
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_vt_row:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+14
        ldd r24, Y+15
        push r24
        push r25
        ldd r25, Y+12
        ldd r24, Y+13
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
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
        jmp L145
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_whose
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
L145:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L143
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L143:
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        breq . + 6
        jmp L148
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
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
        brne . + 4
        ldi r24, 0
L148:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L146
        ldi r24, 0
        ldi r25, 0
        adiw r28, 4
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L146:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_div
        movw r24, r22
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
f_vt_check:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        call f_tm_whose
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        call f_tm_find
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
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
        jmp L151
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
        breq . + 6
        jmp L151
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_tm_inside
        pop r0
        pop r0
        push r24
        push r25
        ldd r25, Y+26
        ldd r24, Y+27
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
        jmp L151
        ldd r25, Y+26
        ldd r24, Y+27
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, 86
        ldi r25, 123
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L151:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L149
        ldi r24, 255
        ldi r25, 255
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L149:
        ldd r25, Y+26
        ldd r24, Y+27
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
        jmp L154
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 5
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
        ldi r24, 2
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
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
        cp r24, r22
        cpc r25, r23
        ldi r24, 1
        ldi r25, 0
        brlt . + 4
        ldi r24, 0
L154:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L152
        ldi r24, 255
        ldi r25, 255
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L152:
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+5
        ldd r24, Y+6
        std Y+19, r25
        std Y+20, r24
L155:
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+19
        ldd r24, Y+20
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
        jmp L157
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+11, r25
        std Y+12, r24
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
        std Y+13, r25
        std Y+14, r24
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
        std Y+15, r25
        std Y+16, r24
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
        brlt . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        breq . + 6
        jmp L160
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 15
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brge . + 4
        ldi r24, 0
L160:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L158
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
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L158:
        ldd r25, Y+11
        ldd r24, Y+12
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L161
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
        breq . + 6
        jmp L165
        ldd r25, Y+13
        ldd r24, Y+14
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
        breq . + 6
        jmp L165
        ldd r25, Y+15
        ldd r24, Y+16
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
        breq . + 6
        jmp L165
        ldd r25, Y+15
        ldd r24, Y+16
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
L165:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L163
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
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L163:
        ldd r25, Y+11
        ldd r24, Y+12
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L168
        ldd r25, Y+13
        ldd r24, Y+14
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        breq . + 6
        jmp L169
        ldd r25, Y+15
        ldd r24, Y+16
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
        brge . + 4
        ldi r24, 0
L169:
L168:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L166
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
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L166:
L161:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 11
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
        jmp L170
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_vt_row
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+17, r25
        std Y+18, r24
        ldd r25, Y+17
        ldd r24, Y+18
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
        jmp L174
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_vt_row
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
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
L174:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L172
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
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L172:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 14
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
        jmp L177
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_vt_row
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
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
L177:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L175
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
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L175:
L170:
L156:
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
        jmp L155
L157:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_vt_work:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+30
        ldd r24, Y+31
        push r24
        push r25
        ldd r25, Y+28
        ldd r24, Y+29
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+1
        ldd r24, Y+2
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+3, r25
        std Y+4, r24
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
        jmp L178
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L178:
        ldd r25, Y+3
        ldd r24, Y+4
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L180
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L180:
        ldd r25, Y+30
        ldd r24, Y+31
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
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+30
        ldd r24, Y+31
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
        add r24, r22
        adc r25, r23
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 11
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
        jmp L182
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
        std Y+11, r25
        std Y+12, r24
        ldi r24, 0
        ldi r25, 0
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+30
        ldd r24, Y+31
        push r24
        push r25
        ldd r25, Y+28
        ldd r24, Y+29
        push r24
        push r25
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        call f_vt_row
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+19, r25
        std Y+20, r24
L184:
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldd r25, Y+19
        ldd r24, Y+20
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
        jmp L186
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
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
        std Y+15, r25
        std Y+16, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 14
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
        jmp L187
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldi r24, 255
        ldi r25, 255
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        std Y+15, r25
        std Y+16, r24
        jmp L188
L187:
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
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
        std Y+17, r25
        std Y+18, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 11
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
        jmp L189
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldd r25, Y+17
        ldd r24, Y+18
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        std Y+15, r25
        std Y+16, r24
        jmp L190
L189:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 12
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
        jmp L191
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldd r25, Y+17
        ldd r24, Y+18
        pop r23
        pop r22
        or r24, r22
        or r25, r23
        std Y+15, r25
        std Y+16, r24
        jmp L192
L191:
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        ldd r25, Y+17
        ldd r24, Y+18
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        std Y+15, r25
        std Y+16, r24
L192:
L190:
L188:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldd r25, Y+13
        ldd r24, Y+14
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
        ldd r25, Y+15
        ldd r24, Y+16
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L185:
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
        jmp L184
L186:
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L182:
        ldi r24, 0
        ldi r25, 0
        std Y+9, r25
        std Y+10, r24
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
        jmp L193
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        and r24, r22
        and r25, r23
        std Y+9, r25
        std Y+10, r24
        jmp L194
L193:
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
        jmp L195
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        or r24, r22
        or r25, r23
        std Y+9, r25
        std Y+10, r24
        jmp L196
L195:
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
        jmp L197
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        std Y+9, r25
        std Y+10, r24
        jmp L198
L197:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 5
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
        jmp L199
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldi r24, 255
        ldi r25, 255
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
        std Y+9, r25
        std Y+10, r24
        jmp L200
L199:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 6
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
        jmp L201
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+9, r25
        std Y+10, r24
        jmp L202
L201:
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 7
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
        jmp L203
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        std Y+9, r25
        std Y+10, r24
        jmp L204
L203:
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
        brne . + 6
        jmp L205
        ldd r25, Y+5
        ldd r24, Y+6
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
        jmp L207
        ldi r24, 1
        ldi r25, 0
        std Y+9, r25
        std Y+10, r24
L207:
        jmp L206
L205:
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
        std Y+9, r25
        std Y+10, r24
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
        jmp L209
        ldd r25, Y+7
        ldd r24, Y+8
        std Y+9, r25
        std Y+10, r24
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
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
        ldd r25, Y+9
        ldd r24, Y+10
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 20
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
f_vt_run:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        call f_vt_check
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L211
        lds r24, 0x14d2
        lds r25, 0x14d3
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x14d2, r24
        sts 0x14d3, r25
        ldi r24, 0
        ldi r25, 0
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L211:
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        call f_tm_whose
        pop r0
        pop r0
        std Y+1, r25
        std Y+2, r24
        ldd r25, Y+26
        ldd r24, Y+27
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
        std Y+3, r25
        std Y+4, r24
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+24
        ldd r24, Y+25
        std Y+11, r25
        std Y+12, r24
L213:
        ldd r25, Y+5
        ldd r24, Y+6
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
        jmp L215
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+3
        ldd r24, Y+4
        std Y+13, r25
        std Y+14, r24
L216:
        ldd r25, Y+7
        ldd r24, Y+8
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
        jmp L218
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_vt_work
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
L217:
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
        jmp L216
L218:
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+3
        ldd r24, Y+4
        std Y+15, r25
        std Y+16, r24
L219:
        ldd r25, Y+7
        ldd r24, Y+8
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
        jmp L221
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L222
        ldd r25, Y+9
        ldd r24, Y+10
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
        ldd r25, Y+26
        ldd r24, Y+27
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
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L222:
L220:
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
        jmp L219
L221:
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldd r25, Y+3
        ldd r24, Y+4
        std Y+17, r25
        std Y+18, r24
L224:
        ldd r25, Y+7
        ldd r24, Y+8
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
        jmp L226
        ldd r25, Y+26
        ldd r24, Y+27
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L227
        ldd r25, Y+9
        ldd r24, Y+10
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
        ldd r25, Y+9
        ldd r24, Y+10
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
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L227:
L225:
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
        jmp L224
L226:
        ldd r25, Y+26
        ldd r24, Y+27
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
        ldd r25, Y+26
        ldd r24, Y+27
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
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L214:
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
        jmp L213
L215:
        ldi r24, 1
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
f_vt_name:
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L229
        ldi r24, lo8(s_24)
        ldi r25, hi8(s_24)
        pop r29
        pop r28
        ret
L229:
        ldd r25, Y+6
        ldd r24, Y+7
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
        jmp L231
        ldi r24, lo8(s_25)
        ldi r25, hi8(s_25)
        pop r29
        pop r28
        ret
L231:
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L233
        ldi r24, lo8(s_26)
        ldi r25, hi8(s_26)
        pop r29
        pop r28
        ret
L233:
        ldd r25, Y+6
        ldd r24, Y+7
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
        jmp L235
        ldi r24, lo8(s_27)
        ldi r25, hi8(s_27)
        pop r29
        pop r28
        ret
L235:
        ldd r25, Y+6
        ldd r24, Y+7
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
        jmp L237
        ldi r24, lo8(s_28)
        ldi r25, hi8(s_28)
        pop r29
        pop r28
        ret
L237:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 5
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
        jmp L239
        ldi r24, lo8(s_29)
        ldi r25, hi8(s_29)
        pop r29
        pop r28
        ret
L239:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 6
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
        jmp L241
        ldi r24, lo8(s_30)
        ldi r25, hi8(s_30)
        pop r29
        pop r28
        ret
L241:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 7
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
        jmp L243
        ldi r24, lo8(s_31)
        ldi r25, hi8(s_31)
        pop r29
        pop r28
        ret
L243:
        ldd r25, Y+6
        ldd r24, Y+7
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
        brne . + 6
        jmp L245
        ldi r24, lo8(s_32)
        ldi r25, hi8(s_32)
        pop r29
        pop r28
        ret
L245:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 9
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
        jmp L247
        ldi r24, lo8(s_33)
        ldi r25, hi8(s_33)
        pop r29
        pop r28
        ret
L247:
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
        breq . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L249
        ldi r24, lo8(s_34)
        ldi r25, hi8(s_34)
        pop r29
        pop r28
        ret
L249:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 11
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
        jmp L251
        ldi r24, lo8(s_35)
        ldi r25, hi8(s_35)
        pop r29
        pop r28
        ret
L251:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 12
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
        jmp L253
        ldi r24, lo8(s_36)
        ldi r25, hi8(s_36)
        pop r29
        pop r28
        ret
L253:
        ldd r25, Y+6
        ldd r24, Y+7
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
        jmp L255
        ldi r24, lo8(s_37)
        ldi r25, hi8(s_37)
        pop r29
        pop r28
        ret
L255:
        ldd r25, Y+6
        ldd r24, Y+7
        push r24
        push r25
        ldi r24, 14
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
        jmp L257
        ldi r24, lo8(s_38)
        ldi r25, hi8(s_38)
        pop r29
        pop r28
        ret
L257:
        ldi r24, lo8(s_39)
        ldi r25, hi8(s_39)
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
f_vt_list:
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
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+9, r25
        std Y+10, r24
L259:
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
        jmp L261
        ldd r25, Y+16
        ldd r24, Y+17
        push r24
        push r25
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        call f_vt_at
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+5, r25
        std Y+6, r24
        ldd r25, Y+5
        ldd r24, Y+6
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        std Y+7, r25
        std Y+8, r24
        ldi r24, lo8(s_40)
        ldi r25, hi8(s_40)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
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
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_vt_name
        pop r0
        pop r0
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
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
        brge . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L262
        ldi r24, lo8(s_41)
        ldi r25, hi8(s_41)
        push r24
        push r25
        call f_tm_puts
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
        call f_tm_putn
        pop r0
        pop r0
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldi r24, 5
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
        jmp L266
        ldd r25, Y+7
        ldd r24, Y+8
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
        brne . + 4
        ldi r24, 0
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L266
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldi r24, 14
        ldi r25, 0
        pop r23
        pop r22
        cp r22, r24
        cpc r23, r25
        ldi r24, 1
        ldi r25, 0
        brne . + 4
        ldi r24, 0
L266:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L264
        ldi r24, lo8(s_42)
        ldi r25, hi8(s_42)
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
L264:
L262:
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldi r24, 11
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
        jmp L267
        ldi r24, lo8(s_43)
        ldi r25, hi8(s_43)
        push r24
        push r25
        call f_tm_puts
        pop r0
        pop r0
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
        call f_tm_putn
        pop r0
        pop r0
L267:
        call f_tm_nl
L260:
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
        jmp L259
L261:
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
f_puts:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
L269:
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
        jmp L270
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
        jmp L269
L270:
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
        jmp L271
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
L271:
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
        jmp L273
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
L273:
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
L275:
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
        jmp L277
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
L277:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L276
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
        jmp L275
L276:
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
L278:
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
        jmp L279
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
        jmp L278
L279:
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
L280:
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
        jmp L282
        ldi r24, 32
        ldi r25, 0
        push r24
        push r25
        call f___putc
        pop r0
        pop r0
L281:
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
        jmp L280
L282:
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
        lds r24, 0x14d4
        lds r25, 0x14d5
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
        jmp L283
        ldi r24, 0
        ldi r25, 0
        adiw r28, 2
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L283:
        ldi r24, lo8(b_CAB)
        ldi r25, hi8(b_CAB)
        push r24
        push r25
        lds r24, 0x14d4
        lds r25, 0x14d5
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
        lds r24, 0x14d4
        lds r25, 0x14d5
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x14d4, r24
        sts 0x14d5, r25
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
        lds r24, 0x14d4
        lds r25, 0x14d5
        std Y+5, r25
        std Y+6, r24
L285:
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
        jmp L287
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
        jmp L288
        ldd r25, Y+3
        ldd r24, Y+4
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L288:
L286:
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
        jmp L285
L287:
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
        jmp L290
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
        ldi r24, lo8(s_44)
        ldi r25, hi8(s_44)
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
L290:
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
        ldi r24, lo8(s_45)
        ldi r25, hi8(s_45)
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
        ldi r24, lo8(s_46)
        ldi r25, hi8(s_46)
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
L292:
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
        jmp L294
        ldi r24, 2
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldi r24, 1
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
L295:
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
        jmp L296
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
        jmp L297
        ldi r24, 0
        ldi r25, 0
        std Y+5, r25
        std Y+6, r24
        jmp L296
L297:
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
        jmp L295
L296:
        ldd r25, Y+5
        ldd r24, Y+6
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L299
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
L299:
L293:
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
        jmp L292
L294:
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
        ldi r24, lo8(s_47)
        ldi r25, hi8(s_47)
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
L301:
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
        jmp L303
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
L302:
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
        jmp L301
L303:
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
L304:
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
        jmp L306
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
L305:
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
        jmp L304
L306:
        ldi r24, lo8(s_48)
        ldi r25, hi8(s_48)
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
        jmp L307
        ldi r24, 0
        ldi r25, 0
        pop r29
        pop r28
        ret
L307:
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
        lds r24, 0x14d6
        lds r25, 0x14d7
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x14d6, r24
        sts 0x14d7, r25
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
        sts 0x14d6, r24
        sts 0x14d7, r25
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
        ldi r24, lo8(s_49)
        ldi r25, hi8(s_49)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x14d6
        lds r25, 0x14d7
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_50)
        ldi r25, hi8(s_50)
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
        jmp L309
        ldi r24, lo8(s_51)
        ldi r25, hi8(s_51)
        std Y+20, r25
        std Y+21, r24
L309:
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
        jmp L311
        ldi r24, 31
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
L311:
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+9, r25
        std Y+10, r24
L313:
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
        jmp L315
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
L314:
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
        jmp L313
L315:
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
L316:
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
        jmp L318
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
L319:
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
        jmp L321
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
        jmp L322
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
L322:
L320:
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
        jmp L319
L321:
L317:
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
        jmp L316
L318:
        ldi r24, lo8(s_52)
        ldi r25, hi8(s_52)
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
        ldi r24, lo8(s_53)
        ldi r25, hi8(s_53)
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
        ldi r24, lo8(s_54)
        ldi r25, hi8(s_54)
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
        ldi r24, lo8(s_55)
        ldi r25, hi8(s_55)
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
        ldi r24, lo8(s_56)
        ldi r25, hi8(s_56)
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
        ldi r24, lo8(s_57)
        ldi r25, hi8(s_57)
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
        ldi r24, lo8(s_58)
        ldi r25, hi8(s_58)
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
        ldi r24, lo8(s_59)
        ldi r25, hi8(s_59)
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
        ldi r24, lo8(s_60)
        ldi r25, hi8(s_60)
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
        ldi r24, lo8(s_61)
        ldi r25, hi8(s_61)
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        jmp L324
        ldi r24, lo8(s_62)
        ldi r25, hi8(s_62)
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
L324:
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
        jmp L326
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_tm_holds
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        lds r24, 0x14d8
        lds r25, 0x14d9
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
        jmp L328
        lds r24, 0x14d8
        lds r25, 0x14d9
        push r24
        push r25
        call f_tm_may
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
L328:
L326:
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
        jmp L330
        ldi r24, lo8(s_63)
        ldi r25, hi8(s_63)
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
L330:
        ldi r24, lo8(s_64)
        ldi r25, hi8(s_64)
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
        ldi r24, lo8(s_65)
        ldi r25, hi8(s_65)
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
        ldi r24, lo8(s_66)
        ldi r25, hi8(s_66)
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
L332:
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
        jmp L333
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
        jmp L334
        jmp L332
L334:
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
        jmp L338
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
L338:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L336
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
        jmp L337
L336:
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
        jmp L341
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
L341:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L339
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
        jmp L340
L339:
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
        jmp L344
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
L344:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L342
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
        jmp L343
L342:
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
        jmp L345
        ldi r24, 255
        ldi r25, 255
        adiw r28, 8
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L345:
L343:
L340:
L337:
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
        jmp L347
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
L347:
        jmp L332
L333:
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        jmp L349
        call f_room
        adiw r28, 18
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L349:
        ldi r24, 24
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        ldi r24, lo8(s_67)
        ldi r25, hi8(s_67)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+3, r25
        std Y+4, r24
L351:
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
        jmp L352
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
        jmp L353
        ldi r24, lo8(s_68)
        ldi r25, hi8(s_68)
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
L353:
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
        jmp L351
L352:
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
        jmp L355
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
        jmp L355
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
        jmp L355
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
L355:
        std Y+9, r25
        std Y+10, r24
        ldd r25, Y+9
        ldd r24, Y+10
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L356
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
        jmp L356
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
        jmp L356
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
        jmp L356
        lds r24, 0x14d4
        lds r25, 0x14d5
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
L356:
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
        jmp L357
        lds r24, 0x14d8
        lds r25, 0x14d9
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
L357:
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
        jmp L359
        ldi r24, 0
        ldi r25, 0
        std Y+15, r25
        std Y+16, r24
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+17, r25
        std Y+18, r24
L361:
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
        jmp L363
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
L362:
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
        jmp L361
L363:
L359:
L364:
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
        jmp L366
        jmp L365
L366:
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
        jmp L370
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
L370:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L368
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
L368:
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
        jmp L364
L365:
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
        jmp L373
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
L373:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L371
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
        jmp L374
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        call f_tm_take
        pop r0
        pop r0
L374:
        ldi r24, lo8(s_69)
        ldi r25, hi8(s_69)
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
L371:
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
        lds r24, 0x14d8
        lds r25, 0x14d9
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        sts 0x14d8, r24
        sts 0x14d9, r25
        ldi r24, lo8(s_70)
        ldi r25, hi8(s_70)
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
        ldi r24, lo8(s_71)
        ldi r25, hi8(s_71)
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
        ldi r24, lo8(s_72)
        ldi r25, hi8(s_72)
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
        jmp L376
        ldi r24, lo8(s_73)
        ldi r25, hi8(s_73)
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
L376:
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
        jmp L378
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
L378:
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
        jmp L380
        ldi r24, lo8(s_74)
        ldi r25, hi8(s_74)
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
L380:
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
        lds r24, 0x14d4
        lds r25, 0x14d5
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
L382:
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
        jmp L383
        ldi r24, 0
        ldi r25, 0
        std Y+7, r25
        std Y+8, r24
        ldi r24, 5
        ldi r25, 0
        std Y+9, r25
        std Y+10, r24
L384:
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
        jmp L386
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
L385:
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
        jmp L384
L386:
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
        jmp L382
L383:
        lds r24, 0x14d4
        lds r25, 0x14d5
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        sts 0x14d4, r24
        sts 0x14d5, r25
        ldi r24, lo8(s_75)
        ldi r25, hi8(s_75)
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
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        jmp L387
        ldi r24, lo8(s_76)
        ldi r25, hi8(s_76)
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
L387:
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
        ldi r24, lo8(s_77)
        ldi r25, hi8(s_77)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_tm_list
        ldi r24, lo8(s_78)
        ldi r25, hi8(s_78)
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
        ldi r24, lo8(s_79)
        ldi r25, hi8(s_79)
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
        jmp L389
        ldi r24, lo8(s_82)
        ldi r25, hi8(s_82)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L390
L389:
        ldi r24, lo8(s_83)
        ldi r25, hi8(s_83)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
L390:
        ldi r24, lo8(s_84)
        ldi r25, hi8(s_84)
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
        ldi r24, lo8(s_87)
        ldi r25, hi8(s_87)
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
        ldi r24, lo8(s_88)
        ldi r25, hi8(s_88)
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
        ldi r24, lo8(s_89)
        ldi r25, hi8(s_89)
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
f_circuits:
        push r28
        push r29
        in r28, 0x3d
        in r29, 0x3e
        sbiw r28, 22
        out 0x3e, r29
        out 0x3d, r28
        lds r24, 0x14ce
        lds r25, 0x14cf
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
        jmp L391
        ldi r24, lo8(s_90)
        ldi r25, hi8(s_90)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 22
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L391:
        ldi r24, lo8(s_91)
        ldi r25, hi8(s_91)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        call f_vt_new
        pop r0
        pop r0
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
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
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
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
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
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        ldi r24, 4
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
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 5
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
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 6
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
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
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
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        call f_vt_list
        pop r0
        pop r0
        ldi r24, lo8(s_92)
        ldi r25, hi8(s_92)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_93)
        ldi r25, hi8(s_93)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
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
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 12
        ldi r25, 0
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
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
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_94)
        ldi r25, hi8(s_94)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_95)
        ldi r25, hi8(s_95)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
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
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        call f_vt_new
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+3, r25
        std Y+4, r24
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        call f_vt_put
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
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldi r24, 10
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
        call f_vt_set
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
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 6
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
        call f_vt_set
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
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 10
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_96)
        ldi r25, hi8(s_96)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+3
        ldd r24, Y+4
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_get
        pop r0
        pop r0
        pop r0
        pop r0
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
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 16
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
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 16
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
        std Y+7, r25
        std Y+8, r24
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 16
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
        std Y+9, r25
        std Y+10, r24
        ldi r24, 0
        ldi r25, 0
        std Y+11, r25
        std Y+12, r24
        ldi r24, 8
        ldi r25, 0
        std Y+19, r25
        std Y+20, r24
L393:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldd r25, Y+19
        ldd r24, Y+20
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
        jmp L395
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 5
        ldi r25, 0
        pop r23
        pop r22
        call rt_mul
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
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
        ldi r24, 255
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
        pop r23
        pop r22
        sub r22, r24
        sbc r23, r25
        movw r24, r22
        pop r31
        pop r30
        std Z+0, r24
        std Z+1, r25
L394:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+11, r25
        std Y+12, r24
        jmp L393
L395:
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        call f_vt_new
        pop r0
        pop r0
        pop r0
        pop r0
        std Y+13, r25
        std Y+14, r24
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldi r24, 13
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 2
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+15, r25
        std Y+16, r24
        ldi r24, 0
        ldi r25, 0
        std Y+11, r25
        std Y+12, r24
        ldi r24, 8
        ldi r25, 0
        std Y+21, r25
        std Y+22, r24
L396:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldd r25, Y+21
        ldd r24, Y+22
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
        jmp L398
        ldd r25, Y+9
        ldd r24, Y+10
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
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
        push r24
        push r25
        ldd r25, Y+5
        ldd r24, Y+6
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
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
        push r24
        push r25
        ldd r25, Y+7
        ldd r24, Y+8
        push r24
        push r25
        ldd r25, Y+11
        ldd r24, Y+12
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
        pop r23
        pop r22
        eor r24, r22
        eor r25, r23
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
        jmp L399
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
L399:
L397:
        ldd r25, Y+11
        ldd r24, Y+12
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        pop r23
        pop r22
        add r24, r22
        adc r25, r23
        std Y+11, r25
        std Y+12, r24
        jmp L396
L398:
        ldi r24, lo8(s_97)
        ldi r25, hi8(s_97)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+15
        ldd r24, Y+16
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_98)
        ldi r25, hi8(s_98)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+9
        ldd r24, Y+10
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_99)
        ldi r25, hi8(s_99)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+9
        ldd r24, Y+10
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
        ldi r24, lo8(s_100)
        ldi r25, hi8(s_100)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 9
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldi r24, lo8(s_101)
        ldi r25, hi8(s_101)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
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
        jmp L401
        ldi r24, lo8(s_102)
        ldi r25, hi8(s_102)
        jmp L402
L401:
        ldi r24, lo8(s_103)
        ldi r25, hi8(s_103)
L402:
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 3
        ldi r25, 0
        push r24
        push r25
        ldi r24, 4
        ldi r25, 0
        push r24
        push r25
        ldi r24, 0
        ldi r25, 0
        push r24
        push r25
        ldi r24, 6
        ldi r25, 0
        push r24
        push r25
        call f_vt_set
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
        ldi r24, lo8(s_104)
        ldi r25, hi8(s_104)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+1
        ldd r24, Y+2
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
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
        jmp L403
        ldi r24, lo8(s_102)
        ldi r25, hi8(s_102)
        jmp L404
L403:
        ldi r24, lo8(s_103)
        ldi r25, hi8(s_103)
L404:
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        ldi r24, 16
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
        std Y+17, r25
        std Y+18, r24
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        ldd r25, Y+17
        ldd r24, Y+18
        push r24
        push r25
        call f_vt_put
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        pop r0
        ldi r24, lo8(s_105)
        ldi r25, hi8(s_105)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        ldd r25, Y+13
        ldd r24, Y+14
        push r24
        push r25
        ldi r24, 1
        ldi r25, 0
        push r24
        push r25
        call f_vt_run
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
        jmp L405
        ldi r24, lo8(s_102)
        ldi r25, hi8(s_102)
        jmp L406
L405:
        ldi r24, lo8(s_103)
        ldi r25, hi8(s_103)
L406:
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 7
        ldi r25, 0
        push r24
        push r25
        call f_tm_leave
        pop r0
        pop r0
        ldi r24, 8
        ldi r25, 0
        push r24
        push r25
        call f_tm_leave
        pop r0
        pop r0
        ldi r24, lo8(s_106)
        ldi r25, hi8(s_106)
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
        ldi r24, lo8(s_107)
        ldi r25, hi8(s_107)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        adiw r28, 22
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
        ldi r24, 0
        ldi r25, 0
        adiw r28, 22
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
        lds r24, 0x14d4
        lds r25, 0x14d5
        std Y+5, r25
        std Y+6, r24
L407:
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
        jmp L409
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
        ldi r24, lo8(s_40)
        ldi r25, hi8(s_40)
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
L408:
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
        jmp L407
L409:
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
        ldi r24, lo8(s_108)
        ldi r25, hi8(s_108)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, 0
        ldi r25, 0
        std Y+1, r25
        std Y+2, r24
        lds r24, 0x14d4
        lds r25, 0x14d5
        std Y+5, r25
        std Y+6, r24
L410:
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
        jmp L412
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
        jmp L415
        ldd r25, Y+3
        ldd r24, Y+4
        movw r30, r24
        ldd r24, Z+0
        ldd r25, Z+1
        push r24
        push r25
        ldi r24, lo8(s_109)
        ldi r25, hi8(s_109)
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
L415:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L413
        ldi r24, lo8(s_40)
        ldi r25, hi8(s_40)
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
        ldi r24, lo8(s_110)
        ldi r25, hi8(s_110)
        push r24
        push r25
        call f_run
        pop r0
        pop r0
        pop r0
        pop r0
L413:
L411:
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
        jmp L410
L412:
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
L416:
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
        jmp L418
        jmp L416
L418:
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
        jmp L420
        jmp L417
L420:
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
        jmp L424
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
L424:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L422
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
        jmp L425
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
L425:
        jmp L416
L422:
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
        jmp L429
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
L429:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L427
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
L427:
        jmp L416
L417:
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
L430:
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
        jmp L432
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
L432:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L431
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
        jmp L430
L431:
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
        jmp L433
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
L435:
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
        jmp L436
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
        jmp L435
L436:
L433:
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
        jmp L437
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L437:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_111)
        ldi r25, hi8(s_111)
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
        jmp L439
        ldi r24, lo8(s_112)
        ldi r25, hi8(s_112)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_113)
        ldi r25, hi8(s_113)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_114)
        ldi r25, hi8(s_114)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_115)
        ldi r25, hi8(s_115)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_116)
        ldi r25, hi8(s_116)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_117)
        ldi r25, hi8(s_117)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_118)
        ldi r25, hi8(s_118)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_119)
        ldi r25, hi8(s_119)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_120)
        ldi r25, hi8(s_120)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_121)
        ldi r25, hi8(s_121)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_122)
        ldi r25, hi8(s_122)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_123)
        ldi r25, hi8(s_123)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_124)
        ldi r25, hi8(s_124)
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
L439:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_125)
        ldi r25, hi8(s_125)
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
        jmp L441
        call f_listing
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L441:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_126)
        ldi r25, hi8(s_126)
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
        jmp L443
        call f_selftest
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L443:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_127)
        ldi r25, hi8(s_127)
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
        jmp L445
        ldi r24, 0
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L445:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_128)
        ldi r25, hi8(s_128)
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
        jmp L447
        call f_room
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L447:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_129)
        ldi r25, hi8(s_129)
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
        jmp L449
        call f_load
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L449:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_130)
        ldi r25, hi8(s_130)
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
        jmp L451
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
L451:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_131)
        ldi r25, hi8(s_131)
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
        jmp L453
        call f_tm_list
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L453:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_132)
        ldi r25, hi8(s_132)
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
        jmp L455
        call f_tm_check
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_107)
        ldi r25, hi8(s_107)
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
L455:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_133)
        ldi r25, hi8(s_133)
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
        jmp L457
        call f_trial
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L457:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_134)
        ldi r25, hi8(s_134)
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
        jmp L459
        call f_circuits
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L459:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_135)
        ldi r25, hi8(s_135)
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
        jmp L463
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_136)
        ldi r25, hi8(s_136)
        push r24
        push r25
        call f_same
        pop r0
        pop r0
        pop r0
        pop r0
L463:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L461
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
        jmp L464
        ldi r24, lo8(s_73)
        ldi r25, hi8(s_73)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L465
L464:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_136)
        ldi r25, hi8(s_136)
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
        jmp L466
        ldi r24, lo8(s_137)
        ldi r25, hi8(s_137)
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
        ldi r24, lo8(s_138)
        ldi r25, hi8(s_138)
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
        ldi r24, lo8(s_139)
        ldi r25, hi8(s_139)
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
        jmp L467
L466:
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
        jmp L468
        ldi r24, lo8(s_140)
        ldi r25, hi8(s_140)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        jmp L469
L468:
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
L469:
L467:
L465:
        ldi r24, 1
        ldi r25, 0
        adiw r28, 6
        out 0x3e, r29
        out 0x3d, r28
        pop r29
        pop r28
        ret
L461:
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        std Y+3, r25
        std Y+4, r24
        ldi r24, lo8(b_LINE)
        ldi r25, hi8(b_LINE)
        push r24
        push r25
        ldi r24, lo8(s_141)
        ldi r25, hi8(s_141)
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
        jmp L470
        ldd r25, Y+1
        ldd r24, Y+2
        std Y+3, r25
        std Y+4, r24
L472:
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
        jmp L474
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
L474:
        mov r18, r24
        or r18, r25
        brne . + 6
        jmp L473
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
        jmp L472
L473:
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
        jmp L475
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
L475:
L470:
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
        jmp L477
        ldi r24, lo8(s_142)
        ldi r25, hi8(s_142)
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
L477:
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
        ldi r24, lo8(s_143)
        ldi r25, hi8(s_143)
        push r24
        push r25
        ldi r24, lo8(s_144)
        ldi r25, hi8(s_144)
        push r24
        push r25
        ldi r24, lo8(s_145)
        ldi r25, hi8(s_145)
        push r24
        push r25
        ldi r24, lo8(s_146)
        ldi r25, hi8(s_146)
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
        ldi r24, lo8(s_147)
        ldi r25, hi8(s_147)
        push r24
        push r25
        ldi r24, lo8(s_144)
        ldi r25, hi8(s_144)
        push r24
        push r25
        ldi r24, lo8(s_148)
        ldi r25, hi8(s_148)
        push r24
        push r25
        ldi r24, lo8(s_149)
        ldi r25, hi8(s_149)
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
        ldi r24, lo8(s_150)
        ldi r25, hi8(s_150)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_152)
        ldi r25, hi8(s_152)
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
        ldi r24, lo8(s_153)
        ldi r25, hi8(s_153)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_154)
        ldi r25, hi8(s_154)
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
        ldi r24, lo8(s_155)
        ldi r25, hi8(s_155)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_156)
        ldi r25, hi8(s_156)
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
        ldi r24, lo8(s_157)
        ldi r25, hi8(s_157)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_158)
        ldi r25, hi8(s_158)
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
        ldi r24, lo8(s_159)
        ldi r25, hi8(s_159)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_160)
        ldi r25, hi8(s_160)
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
        ldi r24, lo8(s_161)
        ldi r25, hi8(s_161)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_162)
        ldi r25, hi8(s_162)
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
        ldi r24, lo8(s_163)
        ldi r25, hi8(s_163)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_164)
        ldi r25, hi8(s_164)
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
        ldi r24, lo8(s_109)
        ldi r25, hi8(s_109)
        push r24
        push r25
        ldi r24, lo8(s_151)
        ldi r25, hi8(s_151)
        push r24
        push r25
        ldi r24, lo8(s_165)
        ldi r25, hi8(s_165)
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
        ldi r24, lo8(s_166)
        ldi r25, hi8(s_166)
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
        ldi r24, lo8(s_167)
        ldi r25, hi8(s_167)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x14d4
        lds r25, 0x14d5
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_168)
        ldi r25, hi8(s_168)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        ldi r24, lo8(s_169)
        ldi r25, hi8(s_169)
        push r24
        push r25
        call f_puts
        pop r0
        pop r0
        lds r24, 0x14ce
        lds r25, 0x14cf
        push r24
        push r25
        call f_putn
        pop r0
        pop r0
        ldi r24, lo8(s_170)
        ldi r25, hi8(s_170)
        push r24
        push r25
        call f_say
        pop r0
        pop r0
        call f_selftest
L479:
        ldi r24, lo8(s_171)
        ldi r25, hi8(s_171)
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
        jmp L481
        jmp L480
L481:
        jmp L479
L480:
        ldi r24, lo8(s_172)
        ldi r25, hi8(s_172)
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
        .ascii "constant"; .byte 0
s_25_in_flash:
        .ascii "input"; .byte 0
s_26_in_flash:
        .ascii "and"; .byte 0
s_27_in_flash:
        .ascii "or"; .byte 0
s_28_in_flash:
        .ascii "xor"; .byte 0
s_29_in_flash:
        .ascii "not"; .byte 0
s_30_in_flash:
        .ascii "add"; .byte 0
s_31_in_flash:
        .ascii "sub"; .byte 0
s_32_in_flash:
        .ascii "less"; .byte 0
s_33_in_flash:
        .ascii "choose"; .byte 0
s_34_in_flash:
        .ascii "latch"; .byte 0
s_35_in_flash:
        .ascii "row and"; .byte 0
s_36_in_flash:
        .ascii "row or"; .byte 0
s_37_in_flash:
        .ascii "row xor"; .byte 0
s_38_in_flash:
        .ascii "row not"; .byte 0
s_39_in_flash:
        .ascii "?"; .byte 0
s_40_in_flash:
        .ascii "  "; .byte 0
s_41_in_flash:
        .ascii " of "; .byte 0
s_42_in_flash:
        .ascii " and "; .byte 0
s_43_in_flash:
        .ascii " = "; .byte 0
s_44_in_flash:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_45_in_flash:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_46_in_flash:
        .ascii "Primes below 100:"; .byte 0
s_47_in_flash:
        .ascii "Fibonacci:"; .byte 0
s_48_in_flash:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_49_in_flash:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_50_in_flash:
        .ascii " moves."; .byte 0
s_51_in_flash:
        .ascii "functional objects"; .byte 0
s_52_in_flash:
        .ascii "Its letters in order: ["; .byte 0
s_53_in_flash:
        .ascii "]"; .byte 0
s_54_in_flash:
        .ascii "A word of this machine: "; .byte 0
s_55_in_flash:
        .ascii " bits. 7 * -6 = "; .byte 0
s_56_in_flash:
        .ascii ", 1 << 12 = "; .byte 0
s_57_in_flash:
        .ascii ", 30000 >> 3 = "; .byte 0
s_58_in_flash:
        .ascii ", 30000 // 7 = "; .byte 0
s_59_in_flash:
        .ascii ", 30000 % 7 = "; .byte 0
s_60_in_flash:
        .ascii ", 12 ^ 7 = "; .byte 0
s_61_in_flash:
        .ascii ", ~12 = "; .byte 0
s_62_in_flash:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_63_in_flash:
        .ascii "Trainman has no bank to give now."; .byte 0
s_64_in_flash:
        .ascii "An object that comes now is to lie at "; .byte 0
s_65_in_flash:
        .ascii "; "; .byte 0
s_66_in_flash:
        .ascii " bytes are free."; .byte 0
s_67_in_flash:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_68_in_flash:
        .ascii "That was too short to be an object."; .byte 0
s_69_in_flash:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_70_in_flash:
        .ascii "Taken into the cabinet: "; .byte 0
s_71_in_flash:
        .ascii ", "; .byte 0
s_72_in_flash:
        .ascii " bytes."; .byte 0
s_73_in_flash:
        .ascii "No such object in the cabinet."; .byte 0
s_74_in_flash:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_75_in_flash:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_76_in_flash:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_77_in_flash:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_78_in_flash:
        .ascii "An address inside the second is owner "; .byte 0
s_79_in_flash:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_80_in_flash:
        .ascii "'s."; .byte 0
s_81_in_flash:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_82_in_flash:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_83_in_flash:
        .ascii "GIVEN - that is wrong."; .byte 0
s_84_in_flash:
        .ascii "The call of owner 7 ends: "; .byte 0
s_85_in_flash:
        .ascii " bank comes back."; .byte 0
s_86_in_flash:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_87_in_flash:
        .ascii " faults found."; .byte 0
s_88_in_flash:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_89_in_flash:
        .ascii " faults. The row now:"; .byte 0
s_90_in_flash:
        .ascii "Vatman has no memory to drive in on this machine."; .byte 0
s_91_in_flash:
        .ascii "A full adder written as a circuit - three inputs, five gates:"; .byte 0
s_92_in_flash:
        .ascii "1 + 1 + 1: sum "; .byte 0
s_93_in_flash:
        .ascii ", carry "; .byte 0
s_94_in_flash:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "; .byte 0
s_95_in_flash:
        .ascii ", carries "; .byte 0
s_96_in_flash:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "; .byte 0
s_97_in_flash:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "; .byte 0
s_98_in_flash:
        .ascii " of 8 words right; the first is "; .byte 0
s_99_in_flash:
        .ascii ", the last "; .byte 0
s_100_in_flash:
        .ascii "Three circuits that must not run:"; .byte 0
s_101_in_flash:
        .ascii "  a link that points past the row: "; .byte 0
s_102_in_flash:
        .ascii "refused."; .byte 0
s_103_in_flash:
        .ascii "DRIVEN - that is wrong."; .byte 0
s_104_in_flash:
        .ascii "  a loop that goes through no latch: "; .byte 0
s_105_in_flash:
        .ascii "  a row that is another owner's bank: "; .byte 0
s_106_in_flash:
        .ascii "Owners 7 and 8 leave; the conductor finds "; .byte 0
s_107_in_flash:
        .ascii " faults in the row of banks."; .byte 0
s_108_in_flash:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_109_in_flash:
        .ascii "echo"; .byte 0
s_110_in_flash:
        .byte 0
s_111_in_flash:
        .ascii "help"; .byte 0
s_112_in_flash:
        .ascii "list            the objects of the cabinet"; .byte 0
s_113_in_flash:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_114_in_flash:
        .ascii "meta NAME       its META"; .byte 0
s_115_in_flash:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_116_in_flash:
        .ascii "selftest        every program called"; .byte 0
s_117_in_flash:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_118_in_flash:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_119_in_flash:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_120_in_flash:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_121_in_flash:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_122_in_flash:
        .ascii "trainman        the conductor tried"; .byte 0
s_123_in_flash:
        .ascii "vatman          the driver of circuits in memory tried"; .byte 0
s_124_in_flash:
        .ascii "off             the machine stops"; .byte 0
s_125_in_flash:
        .ascii "list"; .byte 0
s_126_in_flash:
        .ascii "selftest"; .byte 0
s_127_in_flash:
        .ascii "off"; .byte 0
s_128_in_flash:
        .ascii "room"; .byte 0
s_129_in_flash:
        .ascii "load"; .byte 0
s_130_in_flash:
        .ascii "drop"; .byte 0
s_131_in_flash:
        .ascii "banks"; .byte 0
s_132_in_flash:
        .ascii "check"; .byte 0
s_133_in_flash:
        .ascii "trainman"; .byte 0
s_134_in_flash:
        .ascii "vatman"; .byte 0
s_135_in_flash:
        .ascii "show"; .byte 0
s_136_in_flash:
        .ascii "meta"; .byte 0
s_137_in_flash:
        .ascii "name:"; .byte 0
s_138_in_flash:
        .ascii "  type:"; .byte 0
s_139_in_flash:
        .ascii "  what:"; .byte 0
s_140_in_flash:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_141_in_flash:
        .ascii "run"; .byte 0
s_142_in_flash:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_143_in_flash:
        .ascii "readme"; .byte 0
s_144_in_flash:
        .ascii "text"; .byte 0
s_145_in_flash:
        .ascii "what this is"; .byte 0
s_146_in_flash:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_147_in_flash:
        .ascii "rules"; .byte 0
s_148_in_flash:
        .ascii "the rules of the system"; .byte 0
s_149_in_flash:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_150_in_flash:
        .ascii "hello"; .byte 0
s_151_in_flash:
        .ascii "app"; .byte 0
s_152_in_flash:
        .ascii "a greeting"; .byte 0
s_153_in_flash:
        .ascii "primes"; .byte 0
s_154_in_flash:
        .ascii "the primes below 100"; .byte 0
s_155_in_flash:
        .ascii "fib"; .byte 0
s_156_in_flash:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_157_in_flash:
        .ascii "total"; .byte 0
s_158_in_flash:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_159_in_flash:
        .ascii "hanoi"; .byte 0
s_160_in_flash:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_161_in_flash:
        .ascii "sort"; .byte 0
s_162_in_flash:
        .ascii "the letters of a text put in order"; .byte 0
s_163_in_flash:
        .ascii "bits"; .byte 0
s_164_in_flash:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_165_in_flash:
        .ascii "what was typed, said back"; .byte 0
s_166_in_flash:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_167_in_flash:
        .ascii "Cabinet: "; .byte 0
s_168_in_flash:
        .ascii " objects. Type 'help'."; .byte 0
s_169_in_flash:
        .ascii "Trainman holds "; .byte 0
s_170_in_flash:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_171_in_flash:
        .ascii "ninux> "; .byte 0
s_172_in_flash:
        .ascii "The machine stops."; .byte 0

        .bss
