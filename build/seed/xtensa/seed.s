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
        .word g_OWNER
.Lit2:
        .word b_KEY
.Lit3:
        .word 0x5b4e
.Lit4:
        .word 0x5d4e
.Lit5:
        .word g_TM_FROM
.Lit6:
        .word g_TM_BYTES
.Lit7:
        .word g_TM_FAULTS
.Lit8:
        .word 0x1000
.Lit9:
        .word s_1
.Lit10:
        .word s_2
.Lit11:
        .word s_3
.Lit12:
        .word s_4
.Lit13:
        .word s_5
.Lit14:
        .word s_6
.Lit15:
        .word s_7
.Lit16:
        .word s_8
.Lit17:
        .word s_9
.Lit18:
        .word s_10
.Lit19:
        .word s_11
.Lit20:
        .word s_12
.Lit21:
        .word s_13
.Lit22:
        .word s_14
.Lit23:
        .word s_15
.Lit24:
        .word s_16
.Lit25:
        .word s_17
.Lit26:
        .word s_18
.Lit27:
        .word s_19
.Lit28:
        .word s_20
.Lit29:
        .word s_21
.Lit30:
        .word s_22
.Lit31:
        .word s_23
.Lit32:
        .word g_COUNT
.Lit33:
        .word b_CAB
.Lit34:
        .word s_24
.Lit35:
        .word s_25
.Lit36:
        .word s_0
.Lit37:
        .word s_26
.Lit38:
        .word s_27
.Lit39:
        .word s_28
.Lit40:
        .word g_MOVES
.Lit41:
        .word s_29
.Lit42:
        .word s_30
.Lit43:
        .word s_31
.Lit44:
        .word b_WORK
.Lit45:
        .word s_32
.Lit46:
        .word s_33
.Lit47:
        .word 0x7530
.Lit48:
        .word s_34
.Lit49:
        .word s_35
.Lit50:
        .word s_36
.Lit51:
        .word s_37
.Lit52:
        .word s_38
.Lit53:
        .word s_39
.Lit54:
        .word s_40
.Lit55:
        .word s_41
.Lit56:
        .word s_42
.Lit57:
        .word s_43
.Lit58:
        .word s_44
.Lit59:
        .word s_45
.Lit60:
        .word s_46
.Lit61:
        .word s_47
.Lit62:
        .word s_48
.Lit63:
        .word b_HEADBUF
.Lit64:
        .word s_49
.Lit65:
        .word s_50
.Lit66:
        .word s_51
.Lit67:
        .word s_52
.Lit68:
        .word s_53
.Lit69:
        .word s_54
.Lit70:
        .word s_55
.Lit71:
        .word s_56
.Lit72:
        .word s_57
.Lit73:
        .word s_58
.Lit74:
        .word s_59
.Lit75:
        .word s_60
.Lit76:
        .word s_61
.Lit77:
        .word s_62
.Lit78:
        .word s_63
.Lit79:
        .word s_64
.Lit80:
        .word s_65
.Lit81:
        .word s_66
.Lit82:
        .word s_67
.Lit83:
        .word s_68
.Lit84:
        .word s_69
.Lit85:
        .word s_70
.Lit86:
        .word s_71
.Lit87:
        .word s_72
.Lit88:
        .word s_73
.Lit89:
        .word b_LINE
.Lit90:
        .word s_74
.Lit91:
        .word s_75
.Lit92:
        .word s_76
.Lit93:
        .word s_77
.Lit94:
        .word s_78
.Lit95:
        .word s_79
.Lit96:
        .word s_80
.Lit97:
        .word s_81
.Lit98:
        .word s_82
.Lit99:
        .word s_83
.Lit100:
        .word s_84
.Lit101:
        .word s_85
.Lit102:
        .word s_86
.Lit103:
        .word s_87
.Lit104:
        .word s_88
.Lit105:
        .word s_89
.Lit106:
        .word s_90
.Lit107:
        .word s_91
.Lit108:
        .word s_92
.Lit109:
        .word s_93
.Lit110:
        .word s_94
.Lit111:
        .word s_95
.Lit112:
        .word s_96
.Lit113:
        .word s_97
.Lit114:
        .word s_98
.Lit115:
        .word s_99
.Lit116:
        .word s_100
.Lit117:
        .word s_101
.Lit118:
        .word s_102
.Lit119:
        .word s_103
.Lit120:
        .word s_104
.Lit121:
        .word s_105
.Lit122:
        .word s_106
.Lit123:
        .word s_107
.Lit124:
        .word s_108
.Lit125:
        .word s_109
.Lit126:
        .word s_110
.Lit127:
        .word s_111
.Lit128:
        .word s_112
.Lit129:
        .word s_113
.Lit130:
        .word s_114
.Lit131:
        .word f_hello
.Lit132:
        .word s_115
.Lit133:
        .word s_116
.Lit134:
        .word f_primes
.Lit135:
        .word s_117
.Lit136:
        .word s_118
.Lit137:
        .word f_fib
.Lit138:
        .word s_119
.Lit139:
        .word s_120
.Lit140:
        .word f_total
.Lit141:
        .word s_121
.Lit142:
        .word s_122
.Lit143:
        .word f_hanoi
.Lit144:
        .word s_123
.Lit145:
        .word s_124
.Lit146:
        .word f_sort
.Lit147:
        .word s_125
.Lit148:
        .word s_126
.Lit149:
        .word f_bits
.Lit150:
        .word s_127
.Lit151:
        .word f_echo
.Lit152:
        .word b_SLOTS
.Lit153:
        .word 0x40000
.Lit154:
        .word s_128
.Lit155:
        .word s_129
.Lit156:
        .word s_130
.Lit157:
        .word s_131
.Lit158:
        .word s_132
.Lit159:
        .word s_133
.Lit160:
        .word s_134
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
        movi a2, 2
        l32r a4, .Lit1        # g_OWNER
        s32i a2, a4, 0
        call0 f_main
        j halted
        .balign 4
f___putc:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32r a2, .Lit2        # b_KEY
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
        l32r a2, .Lit2        # b_KEY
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
        l32r a2, .Lit2        # b_KEY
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
        l32r a2, .Lit2        # b_KEY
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
f_tm_puts:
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
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_tm_putn:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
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
        j L5
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        quos a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_putn
        addi a1, a1, 4
L5:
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
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_tm_nl:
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
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
        .balign 4
f_tm_head:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        movi a2, 32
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
f_tm_seal:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit3        # 0x5b4e
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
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
f_tm_write:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit3        # 0x5b4e
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        l32i a2, a7, 24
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
        l32i a2, a7, 24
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
        l32i a2, a7, 24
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
        l32i a2, a7, 24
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
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit4        # 0x5d4e
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        l32i a2, a7, 24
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
f_tm_fill:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 12
        addi a6, a7, -8
        s32i a2, a6, 0
L7:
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
        j L9
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
L8:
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
        j L7
L9:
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
f_tm_start:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 15
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, -16
        l32i a3, a1, 0
        addi a1, a1, 4
        and a2, a3, a2
        l32r a4, .Lit5        # g_TM_FROM
        s32i a2, a4, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, -16
        l32i a3, a1, 0
        addi a1, a1, 4
        and a2, a3, a2
        l32r a4, .Lit6        # g_TM_BYTES
        s32i a2, a4, 0
        movi a2, 0
        l32r a4, .Lit7        # g_TM_FAULTS
        s32i a2, a4, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 256
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L10
        movi a2, 0
        l32r a4, .Lit6        # g_TM_BYTES
        s32i a2, a4, 0
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L10:
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 229
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_fill
        addi a1, a1, 12
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_write
        addi a1, a1, 20
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
f_tm_inside:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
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
f_tm_holds:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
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
f_tm_sound:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 8
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit3        # 0x5b4e
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L14
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L14:
        bnez a2, . + 6
        j L12
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L12:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L17
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L17:
        bnez a2, . + 6
        j L15
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L15:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L18
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit4        # 0x5d4e
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L18:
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
f_tm_next:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_sound
        addi a1, a1, 4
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
        j L21
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L21:
        bnez a2, . + 6
        j L19
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L19:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        s32i a2, a7, 8
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L22
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L22:
        l32i a2, a7, 8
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
f_tm_find:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L24:
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L26:
        addi a6, a7, -4
        l32i a2, a6, 0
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
        j L27
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L30
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L30:
        bnez a2, . + 6
        j L28
        addi a6, a7, -4
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L28:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        j L26
L27:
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
f_tm_free:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L31:
        addi a6, a7, -8
        l32i a2, a6, 0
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
        j L33
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L33:
        bnez a2, . + 6
        j L32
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L34
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
L34:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
        j L31
L32:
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
f_tm_largest:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L36:
        addi a6, a7, -8
        l32i a2, a6, 0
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
        j L38
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L38:
        bnez a2, . + 6
        j L37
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L41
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
        beqz a2, . + 6
        j L42
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L42:
L41:
        bnez a2, . + 6
        j L39
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L39:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
        j L36
L37:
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
f_tm_may:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        call0 f_tm_free
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L43
        addi a6, a7, -4
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L43:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit8        # 0x1000
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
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
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L45
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L45:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        quos a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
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
f_tm_give:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -32
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L49
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L49
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L49
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_may
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L49:
        bnez a2, . + 6
        j L47
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L47:
        call0 f_tm_head
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 15
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, -16
        l32i a3, a1, 0
        addi a1, a1, 4
        and a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L50:
        addi a6, a7, -8
        l32i a2, a6, 0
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
        j L51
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L54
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
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L54
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L55
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L55:
L54:
        bnez a2, . + 6
        j L52
        j L51
L52:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
        j L50
L51:
        addi a6, a7, -8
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
        j L56
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L56:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L58
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L58:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a6, a7, -32
        s32i a2, a6, 0
L60:
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -32
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L62
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 229
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L63
        movi a2, 1
        addi a6, a7, -24
        s32i a2, a6, 0
L63:
L61:
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -28
        s32i a2, a6, 0
        j L60
L62:
        addi a6, a7, -24
        l32i a2, a6, 0
        bnez a2, . + 6
        j L65
        l32r a4, .Lit7        # g_TM_FAULTS
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit7        # g_TM_FAULTS
        s32i a2, a4, 0
        l32r a2, .Lit9        # s_1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
L65:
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
        j L67
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_write
        addi a1, a1, 20
L67:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_write
        addi a1, a1, 20
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_head
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_fill
        addi a1, a1, 12
        addi a6, a7, -16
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
f_tm_take:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -20
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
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
        beqz a2, . + 6
        j L71
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L71
        addi a6, a7, -4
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L71:
        bnez a2, . + 6
        j L69
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L69:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L74
        addi a6, a7, -16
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L74
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_sound
        addi a1, a1, 4
L74:
        bnez a2, . + 6
        j L72
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -12
        s32i a2, a6, 0
L72:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L77
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit4        # 0x5d4e
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L77:
        bnez a2, . + 6
        j L75
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L80
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_sound
        addi a1, a1, 4
        bnez a2, . + 6
        j L80
        addi a6, a7, -20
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L80:
        bnez a2, . + 6
        j L78
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -12
        s32i a2, a6, 0
L78:
L75:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 229
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_fill
        addi a1, a1, 12
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_write
        addi a1, a1, 20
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
f_tm_hand:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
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
        beqz a2, . + 6
        j L83
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L83
        addi a6, a7, -4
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L83
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L83:
        bnez a2, . + 6
        j L81
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L81:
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
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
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
f_tm_lock:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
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
        beqz a2, . + 6
        j L86
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L86
        addi a6, a7, -4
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
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L86:
        bnez a2, . + 6
        j L84
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L84:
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
        movi a2, 3
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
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
f_tm_whose:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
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
        j L87
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L87:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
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
f_tm_off:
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
L89:
        addi a6, a7, -8
        l32i a2, a6, 0
        bnez a2, . + 6
        j L91
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L91:
        bnez a2, . + 6
        j L90
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L92:
        addi a6, a7, -12
        l32i a2, a6, 0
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
        j L93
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
        l32i a2, a7, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L96
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L97
        addi a6, a7, -12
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
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L97:
L96:
        bnez a2, . + 6
        j L94
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_take
        addi a1, a1, 4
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
        movi a2, 1
        addi a6, a7, -8
        s32i a2, a6, 0
        j L93
L94:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -12
        s32i a2, a6, 0
        j L92
L93:
        j L89
L90:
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
f_tm_leave:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L98
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L98:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_off
        addi a1, a1, 8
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
f_tm_end_call:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L100
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L100:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_off
        addi a1, a1, 8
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
f_tm_list:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
        j L102
        l32r a2, .Lit10        # s_2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L102:
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -4
        s32i a2, a6, 0
L104:
        addi a6, a7, -4
        l32i a2, a6, 0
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
        j L105
        l32r a2, .Lit11        # s_3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_putn
        addi a1, a1, 4
        l32r a2, .Lit12        # s_4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -4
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
        call0 f_tm_putn
        addi a1, a1, 4
        l32r a2, .Lit13        # s_5
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -4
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L106
        l32r a2, .Lit14        # s_6
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        j L107
L106:
        l32r a2, .Lit15        # s_7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -4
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
        call0 f_tm_putn
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L108
        l32r a2, .Lit16        # s_8
        j L109
L108:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L110
        l32r a2, .Lit17        # s_9
        j L111
L110:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L112
        l32r a2, .Lit18        # s_10
        j L113
L112:
        l32r a2, .Lit19        # s_11
L113:
L111:
L109:
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L114
        l32r a2, .Lit20        # s_12
        j L115
L114:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L116
        l32r a2, .Lit21        # s_13
        j L117
L116:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L118
        l32r a2, .Lit22        # s_14
        j L119
L118:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L120
        l32r a2, .Lit23        # s_15
        j L121
L120:
        l32r a2, .Lit24        # s_16
L121:
L119:
L117:
L115:
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
L107:
        call0 f_tm_nl
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        j L104
L105:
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
f_tm_check:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -32
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L122:
        addi a6, a7, -12
        l32i a2, a6, 0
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
        j L124
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L124:
        bnez a2, . + 6
        j L123
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_sound
        addi a1, a1, 4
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
        j L125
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
        l32r a2, .Lit25        # s_17
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_putn
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit3        # 0x5b4e
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L129
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_seal
        addi a1, a1, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L129:
        bnez a2, . + 6
        j L127
        l32r a2, .Lit26        # s_18
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
        addi a6, a7, -4
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L127:
        l32r a2, .Lit27        # s_19
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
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
        call0 f_tm_putn
        addi a1, a1, 4
        l32r a2, .Lit28        # s_20
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
        j L126
L125:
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L130
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        addi a6, a7, -24
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a6, a7, -32
        s32i a2, a6, 0
L132:
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -32
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L134
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 229
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L135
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
        l32r a2, .Lit29        # s_21
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit5        # g_TM_FROM
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_putn
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
        j L134
L135:
L133:
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -28
        s32i a2, a6, 0
        j L132
L134:
L130:
L126:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_next
        addi a1, a1, 4
        addi a6, a7, -12
        s32i a2, a6, 0
        j L122
L123:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L137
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
        l32r a2, .Lit31        # s_23
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        call0 f_tm_nl
L137:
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
f_puts:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
L139:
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
        j L140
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
        j L139
L140:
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
        j L141
        movi a2, 45
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        l32i a2, a7, 8
        neg a2, a2
        s32i a2, a7, 8
L141:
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
        j L143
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
L143:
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
L145:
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
        j L147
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
L147:
        bnez a2, . + 6
        j L146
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
        j L145
L146:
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
L148:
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
        j L149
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
        j L148
L149:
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
L150:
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
        j L152
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
L151:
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
        j L150
L152:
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
        l32r a4, .Lit32        # g_COUNT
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
        j L153
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L153:
        l32r a2, .Lit33        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit32        # g_COUNT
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
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit32        # g_COUNT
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
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L155:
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
        j L157
        l32r a2, .Lit33        # b_CAB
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
        j L158
        addi a6, a7, -8
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L158:
L156:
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
        j L155
L157:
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
        j L160
        l32i a2, a7, 12
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit34        # s_24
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
L160:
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
        l32r a2, .Lit35        # s_25
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit36        # s_0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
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
        l32r a2, .Lit37        # s_26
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
L162:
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
        j L164
        movi a2, 2
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 1
        addi a6, a7, -12
        s32i a2, a6, 0
L165:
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
        j L166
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
        j L167
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        j L166
L167:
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
        j L165
L166:
        addi a6, a7, -12
        l32i a2, a6, 0
        bnez a2, . + 6
        j L169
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
L169:
L163:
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
        j L162
L164:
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
        l32r a2, .Lit38        # s_27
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
L171:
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
        j L173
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
L172:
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
        j L171
L173:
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
L174:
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
        j L176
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
L175:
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
        j L174
L176:
        l32r a2, .Lit39        # s_28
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
        j L177
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L177:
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
        l32r a4, .Lit40        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit40        # g_MOVES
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
        l32r a4, .Lit40        # g_MOVES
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
        l32r a2, .Lit41        # s_29
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit40        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit42        # s_30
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
        j L179
        l32r a2, .Lit43        # s_31
        s32i a2, a7, 8
L179:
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
        j L181
        movi a2, 31
        addi a6, a7, -4
        s32i a2, a6, 0
L181:
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -20
        s32i a2, a6, 0
L183:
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
        j L185
        l32r a2, .Lit44        # b_WORK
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
L184:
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
        j L183
L185:
        l32r a2, .Lit44        # b_WORK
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
L186:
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
        j L188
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
L189:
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
        j L191
        l32r a2, .Lit44        # b_WORK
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
        l32r a2, .Lit44        # b_WORK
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
        j L192
        l32r a2, .Lit44        # b_WORK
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
        l32r a2, .Lit44        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit44        # b_WORK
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
        l32r a2, .Lit44        # b_WORK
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
L192:
L190:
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
        j L189
L191:
L187:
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
        j L186
L188:
        l32r a2, .Lit45        # s_32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit44        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit46        # s_33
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
        l32r a2, .Lit47        # 0x7530
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit48        # s_34
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit49        # s_35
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
        l32r a2, .Lit50        # s_36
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
        l32r a2, .Lit51        # s_37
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
        l32r a2, .Lit52        # s_38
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
        l32r a2, .Lit53        # s_39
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
        l32r a2, .Lit54        # s_40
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
        l32r a2, .Lit55        # s_41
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
        l32r a2, .Lit30        # s_22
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
f_room:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
        j L194
        l32r a2, .Lit56        # s_42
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
L194:
        call0 f_tm_largest
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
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
        j L196
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a4, .Lit1        # g_OWNER
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_may
        addi a1, a1, 4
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
        j L198
        l32r a4, .Lit1        # g_OWNER
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_may
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
L198:
L196:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 64
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L200
        l32r a2, .Lit57        # s_43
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
L200:
        l32r a2, .Lit58        # s_44
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit59        # s_45
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit60        # s_46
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
f_hexin:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -16
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L202:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L203
        call0 f___getc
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
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L204
        j L202
L204:
        movi a2, -1
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 48
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L208
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 57
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L208:
        bnez a2, . + 6
        j L206
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 48
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        j L207
L206:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 97
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L211
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 102
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L211:
        bnez a2, . + 6
        j L209
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 87
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        j L210
L209:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 65
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L214
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 70
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L214:
        bnez a2, . + 6
        j L212
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 55
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        j L213
L212:
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 46
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L215
        movi a2, -1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L215:
L213:
L210:
L207:
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L217
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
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
L217:
        j L202
L203:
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
f_load:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -36
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
        j L219
        call0 f_room
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L219:
        movi a2, 40
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a2, .Lit61        # s_47
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L221:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L222
        call0 f_hexin
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -28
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
        j L223
        l32r a2, .Lit62        # s_48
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
L223:
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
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
        j L221
L222:
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit63        # b_HEADBUF
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 79
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L225
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 77
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L225
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 83
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L225
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 65
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L225:
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        bnez a2, . + 6
        j L226
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L226
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L226
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L226
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L226:
        addi a6, a7, -20
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        bnez a2, . + 6
        j L227
        l32r a4, .Lit1        # g_OWNER
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_give
        addi a1, a1, 20
        addi a6, a7, -24
        s32i a2, a6, 0
L227:
        addi a6, a7, -24
        l32i a2, a6, 0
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
        j L229
        movi a2, 0
        addi a6, a7, -32
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -36
        s32i a2, a6, 0
L231:
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -36
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L233
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -32
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit63        # b_HEADBUF
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -32
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l8ui a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
L232:
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -32
        s32i a2, a6, 0
        j L231
L233:
L229:
L234:
        call0 f_hexin
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -28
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
        j L236
        j L235
L236:
        addi a6, a7, -24
        l32i a2, a6, 0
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
        j L240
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
L240:
        bnez a2, . + 6
        j L238
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
L238:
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
        j L234
L235:
        addi a6, a7, -24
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
        beqz a2, . + 6
        j L243
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L243:
        bnez a2, . + 6
        j L241
        addi a6, a7, -24
        l32i a2, a6, 0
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
        j L244
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_take
        addi a1, a1, 4
L244:
        l32r a2, .Lit64        # s_49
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
L241:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_lock
        addi a1, a1, 4
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 24
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 28
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a4, .Lit1        # g_OWNER
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit1        # g_OWNER
        s32i a2, a4, 0
        l32r a2, .Lit65        # s_50
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit66        # s_51
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit67        # s_52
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
f_drop:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -20
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_find
        addi a1, a1, 4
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
        j L246
        l32r a2, .Lit68        # s_53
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
L246:
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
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
        j L248
        addi a6, a7, -4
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
        call0 f_tm_whose
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
L248:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L250
        l32r a2, .Lit69        # s_54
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
L250:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        l32r a2, .Lit33        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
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
        addi a6, a7, -12
        s32i a2, a6, 0
L252:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L253
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        movi a2, 5
        addi a6, a7, -20
        s32i a2, a6, 0
L254:
        addi a6, a7, -16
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
        j L256
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L255:
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -16
        s32i a2, a6, 0
        j L254
L256:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 20
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -4
        s32i a2, a6, 0
        j L252
L253:
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32r a4, .Lit32        # g_COUNT
        s32i a2, a4, 0
        l32r a2, .Lit70        # s_55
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
f_trial:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -24
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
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
        j L257
        l32r a2, .Lit71        # s_56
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
L257:
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 100
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_give
        addi a1, a1, 20
        addi a6, a7, -4
        s32i a2, a6, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1000
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_give
        addi a1, a1, 20
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 64
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_give
        addi a1, a1, 20
        addi a6, a7, -12
        s32i a2, a6, 0
        l32r a2, .Lit72        # s_57
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_tm_list
        l32r a2, .Lit73        # s_58
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_whose
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit74        # s_59
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 9
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_hand
        addi a1, a1, 8
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_whose
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit75        # s_60
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit76        # s_61
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_free
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_give
        addi a1, a1, 20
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
        j L259
        l32r a2, .Lit77        # s_62
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L260
L259:
        l32r a2, .Lit78        # s_63
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
L260:
        l32r a2, .Lit79        # s_64
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_end_call
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit80        # s_65
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit81        # s_66
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        call0 f_tm_largest
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 40
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -24
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit82        # s_67
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit4        # 0x5d4e
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 229
        l32i a3, a1, 0
        addi a1, a1, 4
        s8i a2, a3, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        movi a2, 9
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        l32r a2, .Lit83        # s_68
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit84        # s_69
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_tm_list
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
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L261:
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
        j L263
        l32r a2, .Lit33        # b_CAB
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
        l32r a2, .Lit85        # s_70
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
L262:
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
        j L261
L263:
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
        l32r a2, .Lit86        # s_71
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L264:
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
        j L266
        l32r a2, .Lit33        # b_CAB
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
        j L269
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit87        # s_72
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
L269:
        bnez a2, . + 6
        j L267
        l32r a2, .Lit85        # s_70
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
        l32r a2, .Lit88        # s_73
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_run
        addi a1, a1, 8
L267:
L265:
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
        j L264
L266:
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
L270:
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
        j L272
        j L270
L272:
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
        j L274
        j L271
L274:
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
        j L278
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
L278:
        bnez a2, . + 6
        j L276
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
        j L279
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
L279:
        j L270
L276:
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
        j L283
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
L283:
        bnez a2, . + 6
        j L281
        l32r a2, .Lit89        # b_LINE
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
L281:
        j L270
L271:
        l32r a2, .Lit89        # b_LINE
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
        l32r a2, .Lit89        # b_LINE
        addi a6, a7, -4
        s32i a2, a6, 0
L284:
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
        j L286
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
L286:
        bnez a2, . + 6
        j L285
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
        j L284
L285:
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
        j L287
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
L289:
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
        j L290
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
        j L289
L290:
L287:
        l32r a2, .Lit89        # b_LINE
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
        j L291
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L291:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit90        # s_74
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L293
        l32r a2, .Lit91        # s_75
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit92        # s_76
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit93        # s_77
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit94        # s_78
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit95        # s_79
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit96        # s_80
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit97        # s_81
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit98        # s_82
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit99        # s_83
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit100        # s_84
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit101        # s_85
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit102        # s_86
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
L293:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit103        # s_87
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L295
        call0 f_listing
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L295:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit104        # s_88
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L297
        call0 f_selftest
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L297:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit105        # s_89
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L299
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L299:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit106        # s_90
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L301
        call0 f_room
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L301:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit107        # s_91
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L303
        call0 f_load
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L303:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit108        # s_92
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L305
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_drop
        addi a1, a1, 4
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L305:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit109        # s_93
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L307
        call0 f_tm_list
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L307:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit110        # s_94
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L309
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit111        # s_95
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
L309:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit112        # s_96
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L311
        call0 f_trial
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L311:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit113        # s_97
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        beqz a2, . + 6
        j L315
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit114        # s_98
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
L315:
        bnez a2, . + 6
        j L313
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
        j L316
        l32r a2, .Lit68        # s_53
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L317
L316:
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit114        # s_98
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L318
        l32r a2, .Lit115        # s_99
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
        l32r a2, .Lit116        # s_100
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
        l32r a2, .Lit117        # s_101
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
        j L319
L318:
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
        j L320
        l32r a2, .Lit118        # s_102
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L321
L320:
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
L321:
L319:
L317:
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L313:
        l32r a2, .Lit89        # b_LINE
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a2, .Lit89        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit119        # s_103
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L322
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L324:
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
        j L326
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
L326:
        bnez a2, . + 6
        j L325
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
        j L324
L325:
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
        j L327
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
L327:
L322:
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
        j L329
        l32r a2, .Lit120        # s_104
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
L329:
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
        l32r a2, .Lit121        # s_105
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit122        # s_106
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit123        # s_107
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit124        # s_108
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit125        # s_109
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit122        # s_106
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit126        # s_110
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit127        # s_111
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit128        # s_112
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit130        # s_114
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit131        # f_hello
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit132        # s_115
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit133        # s_116
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit134        # f_primes
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit135        # s_117
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit136        # s_118
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit137        # f_fib
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit138        # s_119
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit139        # s_120
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit140        # f_total
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit141        # s_121
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit142        # s_122
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit143        # f_hanoi
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit144        # s_123
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit145        # s_124
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit146        # f_sort
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit147        # s_125
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit148        # s_126
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit149        # f_bits
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit87        # s_72
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit150        # s_127
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit151        # f_echo
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        call0 f_nl
        l32r a2, .Lit152        # b_SLOTS
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit153        # 0x40000
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_start
        addi a1, a1, 8
        l32r a2, .Lit154        # s_128
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit36        # s_0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit155        # s_129
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit32        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit156        # s_130
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit157        # s_131
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit6        # g_TM_BYTES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit158        # s_132
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_selftest
L331:
        l32r a2, .Lit159        # s_133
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
        j L333
        j L332
L333:
        j L331
L332:
        l32r a2, .Lit160        # s_134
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
        .ascii "Trainman: memory nobody had was written to; the bank is cleared and given."; .byte 0
s_2:
        .ascii "  Trainman has no memory to give on this machine."; .byte 0
s_3:
        .ascii "  at "; .byte 0
s_4:
        .ascii ": "; .byte 0
s_5:
        .ascii " bytes, "; .byte 0
s_6:
        .ascii "nobody's"; .byte 0
s_7:
        .ascii "owner "; .byte 0
s_8:
        .ascii ", code"; .byte 0
s_9:
        .ascii ", data"; .byte 0
s_10:
        .ascii ", code locked"; .byte 0
s_11:
        .ascii ", ?"; .byte 0
s_12:
        .ascii ", to the end of the call"; .byte 0
s_13:
        .ascii ", to the end of the program"; .byte 0
s_14:
        .ascii ", until given back"; .byte 0
s_15:
        .ascii ", for good"; .byte 0
s_16:
        .ascii ", no ticket"; .byte 0
s_17:
        .ascii "  the bank at "; .byte 0
s_18:
        .ascii ": its head was written over - the row cannot be walked past it."; .byte 0
s_19:
        .ascii ": its end was written over (owner "; .byte 0
s_20:
        .ascii " ran past what he was given)."; .byte 0
s_21:
        .ascii "  memory nobody has was written to, at "; .byte 0
s_22:
        .ascii "."; .byte 0
s_23:
        .ascii "  the banks do not add up to the memory taken."; .byte 0
s_24:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_25:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_26:
        .ascii "Primes below 100:"; .byte 0
s_27:
        .ascii "Fibonacci:"; .byte 0
s_28:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_29:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_30:
        .ascii " moves."; .byte 0
s_31:
        .ascii "functional objects"; .byte 0
s_32:
        .ascii "Its letters in order: ["; .byte 0
s_33:
        .ascii "]"; .byte 0
s_34:
        .ascii "A word of this machine: "; .byte 0
s_35:
        .ascii " bits. 7 * -6 = "; .byte 0
s_36:
        .ascii ", 1 << 12 = "; .byte 0
s_37:
        .ascii ", 30000 >> 3 = "; .byte 0
s_38:
        .ascii ", 30000 // 7 = "; .byte 0
s_39:
        .ascii ", 30000 % 7 = "; .byte 0
s_40:
        .ascii ", 12 ^ 7 = "; .byte 0
s_41:
        .ascii ", ~12 = "; .byte 0
s_42:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_43:
        .ascii "Trainman has no bank to give now."; .byte 0
s_44:
        .ascii "An object that comes now is to lie at "; .byte 0
s_45:
        .ascii "; "; .byte 0
s_46:
        .ascii " bytes are free."; .byte 0
s_47:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_48:
        .ascii "That was too short to be an object."; .byte 0
s_49:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_50:
        .ascii "Taken into the cabinet: "; .byte 0
s_51:
        .ascii ", "; .byte 0
s_52:
        .ascii " bytes."; .byte 0
s_53:
        .ascii "No such object in the cabinet."; .byte 0
s_54:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_55:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_56:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_57:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_58:
        .ascii "An address inside the second is owner "; .byte 0
s_59:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_60:
        .ascii "'s."; .byte 0
s_61:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_62:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_63:
        .ascii "GIVEN - that is wrong."; .byte 0
s_64:
        .ascii "The call of owner 7 ends: "; .byte 0
s_65:
        .ascii " bank comes back."; .byte 0
s_66:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_67:
        .ascii " faults found."; .byte 0
s_68:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_69:
        .ascii " faults. The row now:"; .byte 0
s_70:
        .ascii "  "; .byte 0
s_71:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_72:
        .ascii "echo"; .byte 0
s_73:
        .byte 0
s_74:
        .ascii "help"; .byte 0
s_75:
        .ascii "list            the objects of the cabinet"; .byte 0
s_76:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_77:
        .ascii "meta NAME       its META"; .byte 0
s_78:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_79:
        .ascii "selftest        every program called"; .byte 0
s_80:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_81:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_82:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_83:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_84:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_85:
        .ascii "trainman        the conductor tried"; .byte 0
s_86:
        .ascii "off             the machine stops"; .byte 0
s_87:
        .ascii "list"; .byte 0
s_88:
        .ascii "selftest"; .byte 0
s_89:
        .ascii "off"; .byte 0
s_90:
        .ascii "room"; .byte 0
s_91:
        .ascii "load"; .byte 0
s_92:
        .ascii "drop"; .byte 0
s_93:
        .ascii "banks"; .byte 0
s_94:
        .ascii "check"; .byte 0
s_95:
        .ascii " faults in the row of banks."; .byte 0
s_96:
        .ascii "trainman"; .byte 0
s_97:
        .ascii "show"; .byte 0
s_98:
        .ascii "meta"; .byte 0
s_99:
        .ascii "name:"; .byte 0
s_100:
        .ascii "  type:"; .byte 0
s_101:
        .ascii "  what:"; .byte 0
s_102:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_103:
        .ascii "run"; .byte 0
s_104:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_105:
        .ascii "readme"; .byte 0
s_106:
        .ascii "text"; .byte 0
s_107:
        .ascii "what this is"; .byte 0
s_108:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_109:
        .ascii "rules"; .byte 0
s_110:
        .ascii "the rules of the system"; .byte 0
s_111:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_112:
        .ascii "hello"; .byte 0
s_113:
        .ascii "app"; .byte 0
s_114:
        .ascii "a greeting"; .byte 0
s_115:
        .ascii "primes"; .byte 0
s_116:
        .ascii "the primes below 100"; .byte 0
s_117:
        .ascii "fib"; .byte 0
s_118:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_119:
        .ascii "total"; .byte 0
s_120:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_121:
        .ascii "hanoi"; .byte 0
s_122:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_123:
        .ascii "sort"; .byte 0
s_124:
        .ascii "the letters of a text put in order"; .byte 0
s_125:
        .ascii "bits"; .byte 0
s_126:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_127:
        .ascii "what was typed, said back"; .byte 0
s_128:
        .ascii "NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_129:
        .ascii "Cabinet: "; .byte 0
s_130:
        .ascii " objects. Type 'help'."; .byte 0
s_131:
        .ascii "Trainman holds "; .byte 0
s_132:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_133:
        .ascii "ninux> "; .byte 0
s_134:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_KEY: .skip 8
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
