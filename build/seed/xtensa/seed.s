# Seed.asmo for Xtensa
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        j after_pool
        .balign 4
.Lit0:
        .word boot_stack_top
.Lit1:
        .word b_KEY
.Lit2:
        .word g_COUNT
.Lit3:
        .word b_CAB
.Lit4:
        .word s_1
.Lit5:
        .word s_2
.Lit6:
        .word s_0
.Lit7:
        .word s_3
.Lit8:
        .word s_4
.Lit9:
        .word s_5
.Lit10:
        .word s_6
.Lit11:
        .word g_MOVES
.Lit12:
        .word s_7
.Lit13:
        .word s_8
.Lit14:
        .word s_9
.Lit15:
        .word b_WORK
.Lit16:
        .word s_10
.Lit17:
        .word s_11
.Lit18:
        .word 0x7530
.Lit19:
        .word s_12
.Lit20:
        .word s_13
.Lit21:
        .word s_14
.Lit22:
        .word s_15
.Lit23:
        .word s_16
.Lit24:
        .word s_17
.Lit25:
        .word s_18
.Lit26:
        .word s_19
.Lit27:
        .word s_20
.Lit28:
        .word s_21
.Lit29:
        .word s_22
.Lit30:
        .word s_23
.Lit31:
        .word b_LINE
.Lit32:
        .word s_24
.Lit33:
        .word s_25
.Lit34:
        .word s_26
.Lit35:
        .word s_27
.Lit36:
        .word s_28
.Lit37:
        .word s_29
.Lit38:
        .word s_30
.Lit39:
        .word s_31
.Lit40:
        .word s_32
.Lit41:
        .word s_33
.Lit42:
        .word s_34
.Lit43:
        .word s_35
.Lit44:
        .word s_36
.Lit45:
        .word s_37
.Lit46:
        .word s_38
.Lit47:
        .word s_39
.Lit48:
        .word s_40
.Lit49:
        .word s_41
.Lit50:
        .word s_42
.Lit51:
        .word s_43
.Lit52:
        .word s_44
.Lit53:
        .word s_45
.Lit54:
        .word s_46
.Lit55:
        .word s_47
.Lit56:
        .word s_48
.Lit57:
        .word s_49
.Lit58:
        .word s_50
.Lit59:
        .word s_51
.Lit60:
        .word s_52
.Lit61:
        .word f_hello
.Lit62:
        .word s_53
.Lit63:
        .word s_54
.Lit64:
        .word f_primes
.Lit65:
        .word s_55
.Lit66:
        .word s_56
.Lit67:
        .word f_fib
.Lit68:
        .word s_57
.Lit69:
        .word s_58
.Lit70:
        .word f_total
.Lit71:
        .word s_59
.Lit72:
        .word s_60
.Lit73:
        .word f_hanoi
.Lit74:
        .word s_61
.Lit75:
        .word s_62
.Lit76:
        .word f_sort
.Lit77:
        .word s_63
.Lit78:
        .word s_64
.Lit79:
        .word f_bits
.Lit80:
        .word s_65
.Lit81:
        .word f_echo
.Lit82:
        .word s_66
.Lit83:
        .word s_67
.Lit84:
        .word s_68
.Lit85:
        .word s_69
.Lit86:
        .word s_70
after_pool:
        l32r a1, .Lit0        # boot_stack_top
        call0 f___start
halted:
        j halted
        .balign 4
f___start:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        call0 f_main
        j halted
        .balign 4
f___putc:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32r a2, .Lit1        # b_KEY
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit1        # b_KEY
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a5, a1, 0
        l32i a4, a1, 4
        l32i a3, a1, 8
        l32i a2, a1, 12
        addi a1, a1, 16
        simcall
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f___getc:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit1        # b_KEY
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a5, a1, 0
        l32i a4, a1, 4
        l32i a3, a1, 8
        l32i a2, a1, 12
        addi a1, a1, 16
        simcall
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L1
        movi a2, -1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L1:
        l32r a2, .Lit1        # b_KEY
        l8ui a2, a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_puts:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
L3:
        l32i a2, a7, 8
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L4
        l32i a2, a7, 8
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        s32i a2, a7, 8
        j L3
L4:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_nl:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        movi a2, 13
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_say:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        call0 f_nl
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_putn:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L5
        movi a2, 45
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        l32i a2, a7, 8
        neg a2, a2
        s32i a2, a7, 8
L5:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L7
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        quos a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
L7:
        movi a2, 48
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        rems a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_same:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
L9:
        l32i a2, a7, 12
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L11
        l32i a2, a7, 12
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L11:
        bnez a2, . + 6
        j L10
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        s32i a2, a7, 12
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        s32i a2, a7, 8
        j L9
L10:
        l32i a2, a7, 12
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_length:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L12:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L13
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L12
L13:
        addi a6, a7, -4
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_pad:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_length
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 8
        addi a6, a7, -8
        s32i a2, a6, 0
L14:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L16
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
L15:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L14
L16:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_put:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L17
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L17:
        l32r a2, .Lit3        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 24
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit2        # g_COUNT
        s32i a2, a4, 0
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_find:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -12
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L19:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L21
        l32r a2, .Lit3        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L22
        addi a6, a7, -8
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L22:
L20:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L19
L21:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_run:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L24
        l32i a2, a7, 12
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit4        # s_1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L24:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        callx0 a2
        addi a1, a1, 4
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_hello:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32r a2, .Lit5        # s_2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit6        # s_0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit7        # s_3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_primes:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -16
        l32r a2, .Lit8        # s_4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 2
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 100
        addi a6, a7, -16
        s32i a2, a6, 0
L26:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L28
        movi a2, 2
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 1
        addi a6, a7, -12
        s32i a2, a6, 0
L29:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a2, a3, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L30
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        rems a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L31
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        j L30
L31:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        j L29
L30:
        addi a6, a7, -12
        l32i a2, a6, 0
        bnez a2, . + 6
        j L33
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
L33:
L27:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L26
L28:
        call0 f_nl
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_fib:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -20
        l32r a2, .Lit9        # s_5
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 1
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        movi a2, 23
        addi a6, a7, -20
        s32i a2, a6, 0
L35:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L37
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L36:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -12
        s32i a2, a6, 0
        j L35
L37:
        call0 f_nl
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_total:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -12
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 1
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 101
        addi a6, a7, -12
        s32i a2, a6, 0
L38:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L40
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
L39:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        j L38
L40:
        l32r a2, .Lit10        # s_6
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        call0 f_nl
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_move:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L41
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L41:
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_move
        addi a1, a1, 16
        l32r a4, .Lit11        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit11        # g_MOVES
        s32i a2, a4, 0
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_move
        addi a1, a1, 16
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_hanoi:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        movi a2, 0
        l32r a4, .Lit11        # g_MOVES
        s32i a2, a4, 0
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_move
        addi a1, a1, 16
        l32r a2, .Lit12        # s_7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit11        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit13        # s_8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_sort:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -28
        l32i a2, a7, 8
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L43
        l32r a2, .Lit14        # s_9
        s32i a2, a7, 8
L43:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_length
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 31
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L45
        movi a2, 31
        addi a6, a7, -4
        s32i a2, a6, 0
L45:
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -20
        s32i a2, a6, 0
L47:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L49
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
L48:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        j L47
L49:
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -24
        s32i a2, a6, 0
L50:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L52
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -28
        s32i a2, a6, 0
L53:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L55
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L56
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
L56:
L54:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -12
        s32i a2, a6, 0
        j L53
L55:
L51:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        j L50
L52:
        l32r a2, .Lit16        # s_10
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit15        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit17        # s_11
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_bits:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -16
        movi a2, 7
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, -6
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 12
        addi a6, a7, -12
        s32i a2, a6, 0
        l32r a2, .Lit18        # 0x7530
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit19        # s_12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit20        # s_13
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit21        # s_14
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        ssl a2
        sll a2, a3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit22        # s_15
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 9
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        ssr a2
        sra a2, a3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit23        # s_16
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        quos a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit24        # s_17
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        rems a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit25        # s_18
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit26        # s_19
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        movi a5, -1
        xor a2, a2, a5
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit7        # s_3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_echo:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_listing:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -12
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L58:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L60
        l32r a2, .Lit3        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a2, .Lit27        # s_20
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_pad
        addi a1, a1, 8
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_pad
        addi a1, a1, 8
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
L59:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L58
L60:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_selftest:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -12
        l32r a2, .Lit28        # s_21
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L61:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L63
        l32r a2, .Lit3        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L66
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit29        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L66:
        bnez a2, . + 6
        j L64
        l32r a2, .Lit27        # s_20
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_pad
        addi a1, a1, 8
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit30        # s_23
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_run
        addi a1, a1, 8
L64:
L62:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L61
L63:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_readline:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L67:
        call0 f___getc
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L69
        j L67
L69:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 13
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L71
        j L68
L71:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L75
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 127
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L75:
        bnez a2, . + 6
        j L73
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L76
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
L76:
        j L67
L73:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L80
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 78
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L80:
        bnez a2, . + 6
        j L78
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
L78:
        j L67
L68:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        call0 f_nl
        addi a6, a7, -4
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_command:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -12
        l32r a2, .Lit31        # b_LINE
        addi a6, a7, -4
        s32i a2, a6, 0
L81:
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L83
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L83:
        bnez a2, . + 6
        j L82
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L81
L82:
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L84
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
L86:
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L87
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L86
L87:
L84:
        l32r a2, .Lit31        # b_LINE
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L88
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L88:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit32        # s_24
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L90
        l32r a2, .Lit33        # s_25
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit34        # s_26
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit35        # s_27
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit36        # s_28
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit37        # s_29
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit38        # s_30
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L90:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit39        # s_31
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L92
        call0 f_listing
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L92:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit40        # s_32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L94
        call0 f_selftest
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L94:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit41        # s_33
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L96
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L96:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit42        # s_34
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        beqz a2, . + 6
        j L100
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit43        # s_35
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
L100:
        bnez a2, . + 6
        j L98
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_find
        addi a1, a1, 4
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L101
        l32r a2, .Lit44        # s_36
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L102
L101:
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit43        # s_35
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L103
        l32r a2, .Lit45        # s_37
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit46        # s_38
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit47        # s_39
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L104
L103:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L105
        l32r a2, .Lit48        # s_40
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L106
L105:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
L106:
L104:
L102:
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L98:
        l32r a2, .Lit31        # b_LINE
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a2, .Lit31        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit49        # s_41
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L107
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L109:
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L111
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L111:
        bnez a2, . + 6
        j L110
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L109
L110:
        addi a6, a7, -4
        l32i a2, a6, 0
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L112
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
L112:
L107:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_find
        addi a1, a1, 4
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L114
        l32r a2, .Lit50        # s_42
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L114:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_run
        addi a1, a1, 8
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_main:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32r a2, .Lit51        # s_43
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit52        # s_44
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit53        # s_45
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit54        # s_46
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit55        # s_47
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit52        # s_44
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit56        # s_48
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit57        # s_49
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit58        # s_50
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit60        # s_52
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit61        # f_hello
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit62        # s_53
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit63        # s_54
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit64        # f_primes
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit65        # s_55
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit66        # s_56
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit67        # f_fib
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit68        # s_57
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit69        # s_58
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit70        # f_total
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit71        # s_59
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit72        # s_60
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit73        # f_hanoi
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit74        # s_61
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit75        # s_62
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit76        # f_sort
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit77        # s_63
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit78        # s_64
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit79        # f_bits
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit29        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit59        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit80        # s_65
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit81        # f_echo
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        call0 f_nl
        l32r a2, .Lit82        # s_66
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit6        # s_0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit83        # s_67
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit2        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit84        # s_68
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_selftest
L116:
        l32r a2, .Lit85        # s_69
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        call0 f_readline
        call0 f_command
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L118
        j L117
L118:
        j L116
L117:
        l32r a2, .Lit86        # s_70
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j halted
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 8
s_0:
        .ascii "Xtensa"; .byte 0
s_1:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_2:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_3:
        .ascii "."; .byte 0
s_4:
        .ascii "Primes below 100:"; .byte 0
s_5:
        .ascii "Fibonacci:"; .byte 0
s_6:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_7:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_8:
        .ascii " moves."; .byte 0
s_9:
        .ascii "functional objects"; .byte 0
s_10:
        .ascii "Its letters in order: ["; .byte 0
s_11:
        .ascii "]"; .byte 0
s_12:
        .ascii "A word of this machine: "; .byte 0
s_13:
        .ascii " bits. 7 * -6 = "; .byte 0
s_14:
        .ascii ", 1 << 12 = "; .byte 0
s_15:
        .ascii ", 30000 >> 3 = "; .byte 0
s_16:
        .ascii ", 30000 // 7 = "; .byte 0
s_17:
        .ascii ", 30000 % 7 = "; .byte 0
s_18:
        .ascii ", 12 ^ 7 = "; .byte 0
s_19:
        .ascii ", ~12 = "; .byte 0
s_20:
        .ascii "  "; .byte 0
s_21:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_22:
        .ascii "echo"; .byte 0
s_23:
        .byte 0
s_24:
        .ascii "help"; .byte 0
s_25:
        .ascii "list            the objects of the cabinet"; .byte 0
s_26:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_27:
        .ascii "meta NAME       its META"; .byte 0
s_28:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_29:
        .ascii "selftest        every program called"; .byte 0
s_30:
        .ascii "off             the machine stops"; .byte 0
s_31:
        .ascii "list"; .byte 0
s_32:
        .ascii "selftest"; .byte 0
s_33:
        .ascii "off"; .byte 0
s_34:
        .ascii "show"; .byte 0
s_35:
        .ascii "meta"; .byte 0
s_36:
        .ascii "No such object in the cabinet."; .byte 0
s_37:
        .ascii "name:"; .byte 0
s_38:
        .ascii "  type:"; .byte 0
s_39:
        .ascii "  what:"; .byte 0
s_40:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_41:
        .ascii "run"; .byte 0
s_42:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_43:
        .ascii "readme"; .byte 0
s_44:
        .ascii "text"; .byte 0
s_45:
        .ascii "what this is"; .byte 0
s_46:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_47:
        .ascii "rules"; .byte 0
s_48:
        .ascii "the rules of the system"; .byte 0
s_49:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_50:
        .ascii "hello"; .byte 0
s_51:
        .ascii "app"; .byte 0
s_52:
        .ascii "a greeting"; .byte 0
s_53:
        .ascii "primes"; .byte 0
s_54:
        .ascii "the primes below 100"; .byte 0
s_55:
        .ascii "fib"; .byte 0
s_56:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_57:
        .ascii "total"; .byte 0
s_58:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_59:
        .ascii "hanoi"; .byte 0
s_60:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_61:
        .ascii "sort"; .byte 0
s_62:
        .ascii "the letters of a text put in order"; .byte 0
s_63:
        .ascii "bits"; .byte 0
s_64:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_65:
        .ascii "what was typed, said back"; .byte 0
s_66:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_67:
        .ascii "Cabinet: "; .byte 0
s_68:
        .ascii " objects. Type 'help'."; .byte 0
s_69:
        .ascii "ninux> "; .byte 0
s_70:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_KEY: .skip 8
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
