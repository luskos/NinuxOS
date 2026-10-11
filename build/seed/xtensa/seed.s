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
        .word 0x7b56
.Lit33:
        .word g_VT_REFUSED
.Lit34:
        .word s_24
.Lit35:
        .word s_25
.Lit36:
        .word s_26
.Lit37:
        .word s_27
.Lit38:
        .word s_28
.Lit39:
        .word s_29
.Lit40:
        .word s_30
.Lit41:
        .word s_31
.Lit42:
        .word s_32
.Lit43:
        .word s_33
.Lit44:
        .word s_34
.Lit45:
        .word s_35
.Lit46:
        .word s_36
.Lit47:
        .word s_37
.Lit48:
        .word s_38
.Lit49:
        .word s_39
.Lit50:
        .word s_40
.Lit51:
        .word s_41
.Lit52:
        .word s_42
.Lit53:
        .word s_43
.Lit54:
        .word g_COUNT
.Lit55:
        .word b_CAB
.Lit56:
        .word s_44
.Lit57:
        .word s_45
.Lit58:
        .word s_0
.Lit59:
        .word s_46
.Lit60:
        .word s_47
.Lit61:
        .word s_48
.Lit62:
        .word g_MOVES
.Lit63:
        .word s_49
.Lit64:
        .word s_50
.Lit65:
        .word s_51
.Lit66:
        .word b_WORK
.Lit67:
        .word s_52
.Lit68:
        .word s_53
.Lit69:
        .word 0x7530
.Lit70:
        .word s_54
.Lit71:
        .word s_55
.Lit72:
        .word s_56
.Lit73:
        .word s_57
.Lit74:
        .word s_58
.Lit75:
        .word s_59
.Lit76:
        .word s_60
.Lit77:
        .word s_61
.Lit78:
        .word s_62
.Lit79:
        .word s_63
.Lit80:
        .word s_64
.Lit81:
        .word s_65
.Lit82:
        .word s_66
.Lit83:
        .word s_67
.Lit84:
        .word s_68
.Lit85:
        .word b_HEADBUF
.Lit86:
        .word s_69
.Lit87:
        .word s_70
.Lit88:
        .word s_71
.Lit89:
        .word s_72
.Lit90:
        .word s_73
.Lit91:
        .word s_74
.Lit92:
        .word s_75
.Lit93:
        .word s_76
.Lit94:
        .word s_77
.Lit95:
        .word s_78
.Lit96:
        .word s_79
.Lit97:
        .word s_80
.Lit98:
        .word s_81
.Lit99:
        .word s_82
.Lit100:
        .word s_83
.Lit101:
        .word s_84
.Lit102:
        .word s_85
.Lit103:
        .word s_86
.Lit104:
        .word s_87
.Lit105:
        .word s_88
.Lit106:
        .word s_89
.Lit107:
        .word s_90
.Lit108:
        .word s_91
.Lit109:
        .word s_92
.Lit110:
        .word s_93
.Lit111:
        .word s_94
.Lit112:
        .word s_95
.Lit113:
        .word s_96
.Lit114:
        .word s_97
.Lit115:
        .word s_98
.Lit116:
        .word s_99
.Lit117:
        .word s_100
.Lit118:
        .word s_101
.Lit119:
        .word s_102
.Lit120:
        .word s_103
.Lit121:
        .word s_104
.Lit122:
        .word s_105
.Lit123:
        .word s_106
.Lit124:
        .word s_107
.Lit125:
        .word s_108
.Lit126:
        .word s_109
.Lit127:
        .word s_110
.Lit128:
        .word b_LINE
.Lit129:
        .word s_111
.Lit130:
        .word s_112
.Lit131:
        .word s_113
.Lit132:
        .word s_114
.Lit133:
        .word s_115
.Lit134:
        .word s_116
.Lit135:
        .word s_117
.Lit136:
        .word s_118
.Lit137:
        .word s_119
.Lit138:
        .word s_120
.Lit139:
        .word s_121
.Lit140:
        .word s_122
.Lit141:
        .word s_123
.Lit142:
        .word s_124
.Lit143:
        .word s_125
.Lit144:
        .word s_126
.Lit145:
        .word s_127
.Lit146:
        .word s_128
.Lit147:
        .word s_129
.Lit148:
        .word s_130
.Lit149:
        .word s_131
.Lit150:
        .word s_132
.Lit151:
        .word s_133
.Lit152:
        .word s_134
.Lit153:
        .word s_135
.Lit154:
        .word s_136
.Lit155:
        .word s_137
.Lit156:
        .word s_138
.Lit157:
        .word s_139
.Lit158:
        .word s_140
.Lit159:
        .word s_141
.Lit160:
        .word s_142
.Lit161:
        .word s_143
.Lit162:
        .word s_144
.Lit163:
        .word s_145
.Lit164:
        .word s_146
.Lit165:
        .word s_147
.Lit166:
        .word s_148
.Lit167:
        .word s_149
.Lit168:
        .word s_150
.Lit169:
        .word s_151
.Lit170:
        .word s_152
.Lit171:
        .word f_hello
.Lit172:
        .word s_153
.Lit173:
        .word s_154
.Lit174:
        .word f_primes
.Lit175:
        .word s_155
.Lit176:
        .word s_156
.Lit177:
        .word f_fib
.Lit178:
        .word s_157
.Lit179:
        .word s_158
.Lit180:
        .word f_total
.Lit181:
        .word s_159
.Lit182:
        .word s_160
.Lit183:
        .word f_hanoi
.Lit184:
        .word s_161
.Lit185:
        .word s_162
.Lit186:
        .word f_sort
.Lit187:
        .word s_163
.Lit188:
        .word s_164
.Lit189:
        .word f_bits
.Lit190:
        .word s_165
.Lit191:
        .word f_echo
.Lit192:
        .word b_SLOTS
.Lit193:
        .word 0x40000
.Lit194:
        .word s_166
.Lit195:
        .word s_167
.Lit196:
        .word s_168
.Lit197:
        .word s_169
.Lit198:
        .word s_170
.Lit199:
        .word s_171
.Lit200:
        .word s_172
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
f_vt_at:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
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
f_vt_new:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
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
        j L139
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L139:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit32        # 0x7b56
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
        l32i a2, a7, 8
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
        movi a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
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
f_vt_set:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -4
        l32i a2, a7, 24
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 20
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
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
        movi a2, 4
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
        l32i a2, a7, 20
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
f_vt_put:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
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
f_vt_get:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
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
f_vt_row:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -8
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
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
        j L143
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_whose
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
L143:
        bnez a2, . + 6
        j L141
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L141:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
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
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L146
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_inside
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L146:
        bnez a2, . + 6
        j L144
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L144:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_holds
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        quos a2, a3, a2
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
f_vt_check:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -40
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_whose
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_find
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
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
        j L149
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
        beqz a2, . + 6
        j L149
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
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L149
        l32i a2, a7, 8
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit32        # 0x7b56
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L149:
        bnez a2, . + 6
        j L147
        movi a2, -1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L147:
        l32i a2, a7, 8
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
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L152
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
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
        movi a5, 1
        blt a2, a3, . + 6
        movi a5, 0
        mov a2, a5
L152:
        bnez a2, . + 6
        j L150
        movi a2, -1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L150:
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a6, a7, -40
        s32i a2, a6, 0
L153:
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -40
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L155
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -32
        s32i a2, a6, 0
        addi a6, a7, -24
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
        beqz a2, . + 6
        j L158
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 15
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L158:
        bnez a2, . + 6
        j L156
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L156:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L159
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
        beqz a2, . + 6
        j L163
        addi a6, a7, -28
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
        beqz a2, . + 6
        j L163
        addi a6, a7, -32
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
        beqz a2, . + 6
        j L163
        addi a6, a7, -32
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
L163:
        bnez a2, . + 6
        j L161
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L161:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L166
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        beqz a2, . + 6
        j L167
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L167:
L166:
        bnez a2, . + 6
        j L164
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L164:
L159:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 11
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L168
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_row
        addi a1, a1, 12
        addi a6, a7, -36
        s32i a2, a6, 0
        addi a6, a7, -36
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
        j L172
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_row
        addi a1, a1, 12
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
L172:
        bnez a2, . + 6
        j L170
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L170:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 14
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L175
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_row
        addi a1, a1, 12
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
L175:
        bnez a2, . + 6
        j L173
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L173:
L168:
L154:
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
        j L153
L155:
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
f_vt_work:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -40
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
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
        j L176
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L176:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L178
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L178:
        l32i a2, a7, 16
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
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a6, a7, -12
        s32i a2, a6, 0
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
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
        call0 f_vt_get
        addi a1, a1, 8
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 11
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L180
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -28
        s32i a2, a6, 0
        l32i a2, a7, 16
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_row
        addi a1, a1, 12
        addi a6, a7, -40
        s32i a2, a6, 0
L182:
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -40
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L184
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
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
        l32i a2, a2, 0
        addi a6, a7, -32
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 14
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L185
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, -1
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a6, a7, -32
        s32i a2, a6, 0
        j L186
L185:
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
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
        l32i a2, a2, 0
        addi a6, a7, -36
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 11
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L187
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -36
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        and a2, a3, a2
        addi a6, a7, -32
        s32i a2, a6, 0
        j L188
L187:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L189
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -36
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        or a2, a3, a2
        addi a6, a7, -32
        s32i a2, a6, 0
        j L190
L189:
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -36
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a6, a7, -32
        s32i a2, a6, 0
L190:
L188:
L186:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -28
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
        addi a6, a7, -32
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L183:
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
        j L182
L184:
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L180:
        movi a2, 0
        addi a6, a7, -20
        s32i a2, a6, 0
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
        j L191
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        and a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L192
L191:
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
        j L193
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        or a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L194
L193:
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
        j L195
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L196
L195:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L197
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, -1
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L198
L197:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L199
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L200
L199:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 7
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L201
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        addi a6, a7, -20
        s32i a2, a6, 0
        j L202
L201:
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
        bnez a2, . + 6
        j L203
        addi a6, a7, -12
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
        j L205
        movi a2, 1
        addi a6, a7, -20
        s32i a2, a6, 0
L205:
        j L204
L203:
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -20
        s32i a2, a6, 0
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
        j L207
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a6, a7, -20
        s32i a2, a6, 0
L207:
L204:
L202:
L200:
L198:
L196:
L194:
L192:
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
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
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
f_vt_run:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -36
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_check
        addi a1, a1, 4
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
        j L209
        l32r a4, .Lit33        # g_VT_REFUSED
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit33        # g_VT_REFUSED
        s32i a2, a4, 0
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L209:
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_whose
        addi a1, a1, 4
        addi a6, a7, -4
        s32i a2, a6, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        l32i a2, a7, 8
        addi a6, a7, -24
        s32i a2, a6, 0
L211:
        addi a6, a7, -12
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
        j L213
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a6, a7, -28
        s32i a2, a6, 0
L214:
        addi a6, a7, -16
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
        j L216
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_work
        addi a1, a1, 12
L215:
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
        j L214
L216:
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a6, a7, -32
        s32i a2, a6, 0
L217:
        addi a6, a7, -16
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
        j L219
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L220
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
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
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L220:
L218:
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
        j L217
L219:
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a6, a7, -36
        s32i a2, a6, 0
L222:
        addi a6, a7, -16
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
        j L224
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L225
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 16
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L225:
L223:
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
        j L222
L224:
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32i a2, a7, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L212:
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
        j L211
L213:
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
f_vt_name:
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
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L227
        l32r a2, .Lit34        # s_24
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L227:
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
        j L229
        l32r a2, .Lit35        # s_25
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L229:
        l32i a2, a7, 8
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
        j L231
        l32r a2, .Lit36        # s_26
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L231:
        l32i a2, a7, 8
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
        j L233
        l32r a2, .Lit37        # s_27
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L233:
        l32i a2, a7, 8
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
        j L235
        l32r a2, .Lit38        # s_28
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L235:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L237
        l32r a2, .Lit39        # s_29
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L237:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L239
        l32r a2, .Lit40        # s_30
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L239:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 7
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L241
        l32r a2, .Lit41        # s_31
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L241:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L243
        l32r a2, .Lit42        # s_32
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L243:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 9
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L245
        l32r a2, .Lit43        # s_33
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L245:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L247
        l32r a2, .Lit44        # s_34
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L247:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 11
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L249
        l32r a2, .Lit45        # s_35
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L249:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L251
        l32r a2, .Lit46        # s_36
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L251:
        l32i a2, a7, 8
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
        j L253
        l32r a2, .Lit47        # s_37
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L253:
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 14
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L255
        l32r a2, .Lit48        # s_38
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L255:
        l32r a2, .Lit49        # s_39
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
f_vt_list:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -20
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
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -20
        s32i a2, a6, 0
L257:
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
        j L259
        l32i a2, a7, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_at
        addi a1, a1, 8
        addi a6, a7, -12
        s32i a2, a6, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit50        # s_40
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_putn
        addi a1, a1, 4
        l32r a2, .Lit12        # s_4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_name
        addi a1, a1, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bge a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L260
        l32r a2, .Lit51        # s_41
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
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
        call0 f_tm_putn
        addi a1, a1, 4
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L264
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L264
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 14
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        bne a3, a2, . + 6
        movi a5, 0
        mov a2, a5
L264:
        bnez a2, . + 6
        j L262
        l32r a2, .Lit52        # s_42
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
L262:
L260:
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 11
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L265
        l32r a2, .Lit53        # s_43
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_puts
        addi a1, a1, 4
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
        call0 f_tm_putn
        addi a1, a1, 4
L265:
        call0 f_tm_nl
L258:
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
        j L257
L259:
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
f_puts:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
L267:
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
        j L268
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
        j L267
L268:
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
        j L269
        movi a2, 45
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
        l32i a2, a7, 8
        neg a2, a2
        s32i a2, a7, 8
L269:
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
        j L271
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
L271:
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
L273:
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
        j L275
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
L275:
        bnez a2, . + 6
        j L274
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
        j L273
L274:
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
L276:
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
        j L277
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
        j L276
L277:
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
L278:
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
        j L280
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f___putc
        addi a1, a1, 4
L279:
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
        j L278
L280:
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
        l32r a4, .Lit54        # g_COUNT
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
        j L281
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L281:
        l32r a2, .Lit55        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit54        # g_COUNT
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
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit54        # g_COUNT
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
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L283:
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
        j L285
        l32r a2, .Lit55        # b_CAB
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
        j L286
        addi a6, a7, -8
        l32i a2, a6, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L286:
L284:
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
        j L283
L285:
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
        j L288
        l32i a2, a7, 12
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit56        # s_44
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
L288:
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
        l32r a2, .Lit57        # s_45
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit58        # s_0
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
        l32r a2, .Lit59        # s_46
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
L290:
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
        j L292
        movi a2, 2
        addi a6, a7, -8
        s32i a2, a6, 0
        movi a2, 1
        addi a6, a7, -12
        s32i a2, a6, 0
L293:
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
        j L294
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
        j L295
        movi a2, 0
        addi a6, a7, -12
        s32i a2, a6, 0
        j L294
L295:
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
        j L293
L294:
        addi a6, a7, -12
        l32i a2, a6, 0
        bnez a2, . + 6
        j L297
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
L297:
L291:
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
        j L290
L292:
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
        l32r a2, .Lit60        # s_47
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
L299:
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
        j L301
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
L300:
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
        j L299
L301:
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
L302:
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
        j L304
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
L303:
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
        j L302
L304:
        l32r a2, .Lit61        # s_48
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
        j L305
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L305:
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
        l32r a4, .Lit62        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32r a4, .Lit62        # g_MOVES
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
        l32r a4, .Lit62        # g_MOVES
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
        l32r a2, .Lit63        # s_49
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit62        # g_MOVES
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit64        # s_50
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
        j L307
        l32r a2, .Lit65        # s_51
        s32i a2, a7, 8
L307:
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
        j L309
        movi a2, 31
        addi a6, a7, -4
        s32i a2, a6, 0
L309:
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -20
        s32i a2, a6, 0
L311:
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
        j L313
        l32r a2, .Lit66        # b_WORK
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
L312:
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
        j L311
L313:
        l32r a2, .Lit66        # b_WORK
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
L314:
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
        j L316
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
L317:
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
        j L319
        l32r a2, .Lit66        # b_WORK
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
        l32r a2, .Lit66        # b_WORK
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
        j L320
        l32r a2, .Lit66        # b_WORK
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
        l32r a2, .Lit66        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit66        # b_WORK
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
        l32r a2, .Lit66        # b_WORK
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
L320:
L318:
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
        j L317
L319:
L315:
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
        j L314
L316:
        l32r a2, .Lit67        # s_52
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit66        # b_WORK
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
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
        l32r a2, .Lit69        # 0x7530
        addi a6, a7, -16
        s32i a2, a6, 0
        l32r a2, .Lit70        # s_54
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        movi a2, 32
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit71        # s_55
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
        l32r a2, .Lit72        # s_56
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
        l32r a2, .Lit73        # s_57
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
        l32r a2, .Lit74        # s_58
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
        l32r a2, .Lit75        # s_59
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
        l32r a2, .Lit76        # s_60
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
        l32r a2, .Lit77        # s_61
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
        j L322
        l32r a2, .Lit78        # s_62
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
L322:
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
        j L324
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
        j L326
        l32r a4, .Lit1        # g_OWNER
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_may
        addi a1, a1, 4
        addi a6, a7, -8
        s32i a2, a6, 0
L326:
L324:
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
        j L328
        l32r a2, .Lit79        # s_63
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
L328:
        l32r a2, .Lit80        # s_64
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
        l32r a2, .Lit81        # s_65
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
        l32r a2, .Lit82        # s_66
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
L330:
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
        j L331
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
        j L332
        j L330
L332:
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
        j L336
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
L336:
        bnez a2, . + 6
        j L334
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
        j L335
L334:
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
        j L339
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
L339:
        bnez a2, . + 6
        j L337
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
        j L338
L337:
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
        j L342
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
L342:
        bnez a2, . + 6
        j L340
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
        j L341
L340:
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
        j L343
        movi a2, -1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L343:
L341:
L338:
L335:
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
        j L345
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
L345:
        j L330
L331:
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
        j L347
        call0 f_room
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L347:
        movi a2, 40
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a2, .Lit83        # s_67
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L349:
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
        j L350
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
        j L351
        l32r a2, .Lit84        # s_68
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
L351:
        l32r a2, .Lit85        # b_HEADBUF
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
        j L349
L350:
        l32r a2, .Lit85        # b_HEADBUF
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
        l32r a2, .Lit85        # b_HEADBUF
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
        l32r a2, .Lit85        # b_HEADBUF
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
        j L353
        l32r a2, .Lit85        # b_HEADBUF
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
        j L353
        l32r a2, .Lit85        # b_HEADBUF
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
        j L353
        l32r a2, .Lit85        # b_HEADBUF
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
L353:
        addi a6, a7, -20
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        bnez a2, . + 6
        j L354
        l32r a2, .Lit85        # b_HEADBUF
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
        j L354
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
        j L354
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
        j L354
        l32r a4, .Lit54        # g_COUNT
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
L354:
        addi a6, a7, -20
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        bnez a2, . + 6
        j L355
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
        l32r a2, .Lit85        # b_HEADBUF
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
L355:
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
        j L357
        movi a2, 0
        addi a6, a7, -32
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -36
        s32i a2, a6, 0
L359:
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
        j L361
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
        l32r a2, .Lit85        # b_HEADBUF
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
L360:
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
        j L359
L361:
L357:
L362:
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
        j L364
        j L363
L364:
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
        j L368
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
L368:
        bnez a2, . + 6
        j L366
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
L366:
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
        j L362
L363:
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
        j L371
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
L371:
        bnez a2, . + 6
        j L369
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
        j L372
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_take
        addi a1, a1, 4
L372:
        l32r a2, .Lit86        # s_69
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
L369:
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
        l32r a2, .Lit87        # s_70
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
        l32r a2, .Lit88        # s_71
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
        l32r a2, .Lit89        # s_72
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
        j L374
        l32r a2, .Lit90        # s_73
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
L374:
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
        j L376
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
L376:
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
        j L378
        l32r a2, .Lit91        # s_74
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
L378:
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        l32r a2, .Lit55        # b_CAB
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a4, .Lit54        # g_COUNT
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
L380:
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
        j L381
        movi a2, 0
        addi a6, a7, -16
        s32i a2, a6, 0
        movi a2, 5
        addi a6, a7, -20
        s32i a2, a6, 0
L382:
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
        j L384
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
L383:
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
        j L382
L384:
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
        j L380
L381:
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32r a4, .Lit54        # g_COUNT
        s32i a2, a4, 0
        l32r a2, .Lit92        # s_75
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
        j L385
        l32r a2, .Lit93        # s_76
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
L385:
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
        l32r a2, .Lit94        # s_77
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_tm_list
        l32r a2, .Lit95        # s_78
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
        l32r a2, .Lit96        # s_79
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
        l32r a2, .Lit97        # s_80
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit98        # s_81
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
        j L387
        l32r a2, .Lit99        # s_82
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L388
L387:
        l32r a2, .Lit100        # s_83
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
L388:
        l32r a2, .Lit101        # s_84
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
        l32r a2, .Lit102        # s_85
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit103        # s_86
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
        l32r a2, .Lit104        # s_87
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
        l32r a2, .Lit105        # s_88
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit106        # s_89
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
f_circuits:
        addi a1, a1, -8
        mov a4, a0
        s32i a4, a1, 4
        s32i a7, a1, 0
        mov a7, a1
        addi a1, a1, -44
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
        j L389
        l32r a2, .Lit107        # s_90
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
L389:
        l32r a2, .Lit108        # s_91
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_new
        addi a1, a1, 8
        addi a6, a7, -4
        s32i a2, a6, 0
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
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
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
        addi a1, a1, 8
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_list
        addi a1, a1, 4
        l32r a2, .Lit109        # s_92
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit110        # s_93
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 12
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
        addi a1, a1, 8
        l32r a2, .Lit111        # s_94
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit112        # s_95
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_new
        addi a1, a1, 8
        addi a6, a7, -8
        s32i a2, a6, 0
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 10
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
        addi a1, a1, 8
        l32r a2, .Lit113        # s_96
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -8
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_get
        addi a1, a1, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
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
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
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
        addi a6, a7, -16
        s32i a2, a6, 0
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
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
        addi a6, a7, -20
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        movi a2, 8
        addi a6, a7, -40
        s32i a2, a6, 0
L391:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -40
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L393
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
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
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 5
        l32i a3, a1, 0
        addi a1, a1, 4
        mull a2, a3, a2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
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
        movi a2, 255
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        sub a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        s32i a2, a3, 0
L392:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -24
        s32i a2, a6, 0
        j L391
L393:
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_new
        addi a1, a1, 8
        addi a6, a7, -28
        s32i a2, a6, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 13
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 2
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
        addi a1, a1, 8
        movi a2, 0
        addi a6, a7, -32
        s32i a2, a6, 0
        movi a2, 0
        addi a6, a7, -24
        s32i a2, a6, 0
        movi a2, 8
        addi a6, a7, -44
        s32i a2, a6, 0
L394:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -44
        l32i a2, a6, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        blt a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L396
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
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
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -12
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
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
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -16
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -24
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
        l32i a2, a2, 0
        l32i a3, a1, 0
        addi a1, a1, 4
        xor a2, a3, a2
        l32i a3, a1, 0
        addi a1, a1, 4
        movi a5, 1
        beq a3, a2, . + 6
        movi a5, 0
        mov a2, a5
        bnez a2, . + 6
        j L397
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
L397:
L395:
        addi a6, a7, -24
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        addi a6, a7, -24
        s32i a2, a6, 0
        j L394
L396:
        l32r a2, .Lit114        # s_97
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -32
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit115        # s_98
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -20
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit116        # s_99
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -20
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 28
        l32i a3, a1, 0
        addi a1, a1, 4
        add a2, a3, a2
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit30        # s_22
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit117        # s_100
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 9
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        l32r a2, .Lit118        # s_101
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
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
        bnez a2, . + 6
        j L399
        l32r a2, .Lit119        # s_102
        j L400
L399:
        l32r a2, .Lit120        # s_103
L400:
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 3
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 4
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 6
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_set
        addi a1, a1, 20
        l32r a2, .Lit121        # s_104
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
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
        bnez a2, . + 6
        j L401
        l32r a2, .Lit119        # s_102
        j L402
L401:
        l32r a2, .Lit120        # s_103
L402:
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 32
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
        addi a6, a7, -36
        s32i a2, a6, 0
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        addi a6, a7, -36
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_put
        addi a1, a1, 12
        l32r a2, .Lit122        # s_105
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        addi a6, a7, -28
        l32i a2, a6, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 1
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_vt_run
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
        bnez a2, . + 6
        j L403
        l32r a2, .Lit119        # s_102
        j L404
L403:
        l32r a2, .Lit120        # s_103
L404:
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 7
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        movi a2, 8
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_leave
        addi a1, a1, 4
        l32r a2, .Lit123        # s_106
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit124        # s_107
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
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L405:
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
        j L407
        l32r a2, .Lit55        # b_CAB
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
        l32r a2, .Lit50        # s_40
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
L406:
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
        j L405
L407:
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
        l32r a2, .Lit125        # s_108
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        movi a2, 0
        addi a6, a7, -4
        s32i a2, a6, 0
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a6, a7, -12
        s32i a2, a6, 0
L408:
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
        j L410
        l32r a2, .Lit55        # b_CAB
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
        j L413
        addi a6, a7, -8
        l32i a2, a6, 0
        l32i a2, a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit126        # s_109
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
L413:
        bnez a2, . + 6
        j L411
        l32r a2, .Lit50        # s_40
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
        l32r a2, .Lit127        # s_110
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_run
        addi a1, a1, 8
L411:
L409:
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
        j L408
L410:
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
L414:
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
        j L416
        j L414
L416:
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
        j L418
        j L415
L418:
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
        j L422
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
L422:
        bnez a2, . + 6
        j L420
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
        j L423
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
L423:
        j L414
L420:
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
        j L427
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
L427:
        bnez a2, . + 6
        j L425
        l32r a2, .Lit128        # b_LINE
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
L425:
        j L414
L415:
        l32r a2, .Lit128        # b_LINE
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
        l32r a2, .Lit128        # b_LINE
        addi a6, a7, -4
        s32i a2, a6, 0
L428:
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
        j L430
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
L430:
        bnez a2, . + 6
        j L429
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
        j L428
L429:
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
        j L431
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
L433:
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
        j L434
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
        j L433
L434:
L431:
        l32r a2, .Lit128        # b_LINE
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
        j L435
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L435:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit129        # s_111
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L437
        l32r a2, .Lit130        # s_112
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit131        # s_113
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit132        # s_114
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit133        # s_115
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit134        # s_116
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit135        # s_117
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit136        # s_118
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit137        # s_119
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit138        # s_120
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit139        # s_121
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit140        # s_122
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit141        # s_123
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit142        # s_124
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
L437:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit143        # s_125
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L439
        call0 f_listing
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L439:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit144        # s_126
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L441
        call0 f_selftest
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L441:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit145        # s_127
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L443
        movi a2, 0
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L443:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit146        # s_128
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L445
        call0 f_room
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L445:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit147        # s_129
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L447
        call0 f_load
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L447:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit148        # s_130
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L449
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
L449:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit149        # s_131
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L451
        call0 f_tm_list
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L451:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit150        # s_132
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L453
        call0 f_tm_check
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit124        # s_107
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
L453:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit151        # s_133
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L455
        call0 f_trial
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L455:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit152        # s_134
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L457
        call0 f_circuits
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L457:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit153        # s_135
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        beqz a2, . + 6
        j L461
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit154        # s_136
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
L461:
        bnez a2, . + 6
        j L459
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
        j L462
        l32r a2, .Lit90        # s_73
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L463
L462:
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit154        # s_136
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L464
        l32r a2, .Lit155        # s_137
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
        l32r a2, .Lit156        # s_138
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
        l32r a2, .Lit157        # s_139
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
        j L465
L464:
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
        j L466
        l32r a2, .Lit158        # s_140
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        j L467
L466:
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
L467:
L465:
L463:
        movi a2, 1
        mov a1, a7
        l32i a7, a1, 0
        l32i a4, a1, 4
        mov a0, a4
        addi a1, a1, 8
        ret
L459:
        l32r a2, .Lit128        # b_LINE
        addi a6, a7, -8
        s32i a2, a6, 0
        l32r a2, .Lit128        # b_LINE
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit159        # s_141
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_same
        addi a1, a1, 8
        bnez a2, . + 6
        j L468
        addi a6, a7, -4
        l32i a2, a6, 0
        addi a6, a7, -8
        s32i a2, a6, 0
L470:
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
        j L472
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
L472:
        bnez a2, . + 6
        j L471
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
        j L470
L471:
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
        j L473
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
L473:
L468:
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
        j L475
        l32r a2, .Lit160        # s_142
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
L475:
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
        l32r a2, .Lit161        # s_143
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit162        # s_144
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit163        # s_145
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit164        # s_146
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit165        # s_147
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit162        # s_144
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit166        # s_148
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit167        # s_149
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit168        # s_150
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit170        # s_152
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit171        # f_hello
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit172        # s_153
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit173        # s_154
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit174        # f_primes
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit175        # s_155
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit176        # s_156
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit177        # f_fib
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit178        # s_157
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit179        # s_158
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit180        # f_total
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit181        # s_159
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit182        # s_160
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit183        # f_hanoi
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit184        # s_161
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit185        # s_162
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit186        # f_sort
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit187        # s_163
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit188        # s_164
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit189        # f_bits
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        l32r a2, .Lit126        # s_109
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit169        # s_151
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit190        # s_165
        addi a1, a1, -4
        s32i a2, a1, 0
        movi a2, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit191        # f_echo
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_put
        addi a1, a1, 20
        call0 f_nl
        l32r a2, .Lit192        # b_SLOTS
        addi a1, a1, -4
        s32i a2, a1, 0
        l32r a2, .Lit193        # 0x40000
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_tm_start
        addi a1, a1, 8
        l32r a2, .Lit194        # s_166
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a2, .Lit58        # s_0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit195        # s_167
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_puts
        addi a1, a1, 4
        l32r a4, .Lit54        # g_COUNT
        l32i a2, a4, 0
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_putn
        addi a1, a1, 4
        l32r a2, .Lit196        # s_168
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        l32r a2, .Lit197        # s_169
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
        l32r a2, .Lit198        # s_170
        addi a1, a1, -4
        s32i a2, a1, 0
        call0 f_say
        addi a1, a1, 4
        call0 f_selftest
L477:
        l32r a2, .Lit199        # s_171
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
        j L479
        j L478
L479:
        j L477
L478:
        l32r a2, .Lit200        # s_172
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
        .ascii "constant"; .byte 0
s_25:
        .ascii "input"; .byte 0
s_26:
        .ascii "and"; .byte 0
s_27:
        .ascii "or"; .byte 0
s_28:
        .ascii "xor"; .byte 0
s_29:
        .ascii "not"; .byte 0
s_30:
        .ascii "add"; .byte 0
s_31:
        .ascii "sub"; .byte 0
s_32:
        .ascii "less"; .byte 0
s_33:
        .ascii "choose"; .byte 0
s_34:
        .ascii "latch"; .byte 0
s_35:
        .ascii "row and"; .byte 0
s_36:
        .ascii "row or"; .byte 0
s_37:
        .ascii "row xor"; .byte 0
s_38:
        .ascii "row not"; .byte 0
s_39:
        .ascii "?"; .byte 0
s_40:
        .ascii "  "; .byte 0
s_41:
        .ascii " of "; .byte 0
s_42:
        .ascii " and "; .byte 0
s_43:
        .ascii " = "; .byte 0
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_45:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_46:
        .ascii "Primes below 100:"; .byte 0
s_47:
        .ascii "Fibonacci:"; .byte 0
s_48:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_49:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_50:
        .ascii " moves."; .byte 0
s_51:
        .ascii "functional objects"; .byte 0
s_52:
        .ascii "Its letters in order: ["; .byte 0
s_53:
        .ascii "]"; .byte 0
s_54:
        .ascii "A word of this machine: "; .byte 0
s_55:
        .ascii " bits. 7 * -6 = "; .byte 0
s_56:
        .ascii ", 1 << 12 = "; .byte 0
s_57:
        .ascii ", 30000 >> 3 = "; .byte 0
s_58:
        .ascii ", 30000 // 7 = "; .byte 0
s_59:
        .ascii ", 30000 % 7 = "; .byte 0
s_60:
        .ascii ", 12 ^ 7 = "; .byte 0
s_61:
        .ascii ", ~12 = "; .byte 0
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_63:
        .ascii "Trainman has no bank to give now."; .byte 0
s_64:
        .ascii "An object that comes now is to lie at "; .byte 0
s_65:
        .ascii "; "; .byte 0
s_66:
        .ascii " bytes are free."; .byte 0
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_68:
        .ascii "That was too short to be an object."; .byte 0
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_70:
        .ascii "Taken into the cabinet: "; .byte 0
s_71:
        .ascii ", "; .byte 0
s_72:
        .ascii " bytes."; .byte 0
s_73:
        .ascii "No such object in the cabinet."; .byte 0
s_74:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_75:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_76:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_78:
        .ascii "An address inside the second is owner "; .byte 0
s_79:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_80:
        .ascii "'s."; .byte 0
s_81:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_83:
        .ascii "GIVEN - that is wrong."; .byte 0
s_84:
        .ascii "The call of owner 7 ends: "; .byte 0
s_85:
        .ascii " bank comes back."; .byte 0
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_87:
        .ascii " faults found."; .byte 0
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_89:
        .ascii " faults. The row now:"; .byte 0
s_90:
        .ascii "Vatman has no memory to drive in on this machine."; .byte 0
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"; .byte 0
s_92:
        .ascii "1 + 1 + 1: sum "; .byte 0
s_93:
        .ascii ", carry "; .byte 0
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "; .byte 0
s_95:
        .ascii ", carries "; .byte 0
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "; .byte 0
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "; .byte 0
s_98:
        .ascii " of 8 words right; the first is "; .byte 0
s_99:
        .ascii ", the last "; .byte 0
s_100:
        .ascii "Three circuits that must not run:"; .byte 0
s_101:
        .ascii "  a link that points past the row: "; .byte 0
s_102:
        .ascii "refused."; .byte 0
s_103:
        .ascii "DRIVEN - that is wrong."; .byte 0
s_104:
        .ascii "  a loop that goes through no latch: "; .byte 0
s_105:
        .ascii "  a row that is another owner's bank: "; .byte 0
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "; .byte 0
s_107:
        .ascii " faults in the row of banks."; .byte 0
s_108:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_109:
        .ascii "echo"; .byte 0
s_110:
        .byte 0
s_111:
        .ascii "help"; .byte 0
s_112:
        .ascii "list            the objects of the cabinet"; .byte 0
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_114:
        .ascii "meta NAME       its META"; .byte 0
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_116:
        .ascii "selftest        every program called"; .byte 0
s_117:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_122:
        .ascii "trainman        the conductor tried"; .byte 0
s_123:
        .ascii "vatman          the driver of circuits in memory tried"; .byte 0
s_124:
        .ascii "off             the machine stops"; .byte 0
s_125:
        .ascii "list"; .byte 0
s_126:
        .ascii "selftest"; .byte 0
s_127:
        .ascii "off"; .byte 0
s_128:
        .ascii "room"; .byte 0
s_129:
        .ascii "load"; .byte 0
s_130:
        .ascii "drop"; .byte 0
s_131:
        .ascii "banks"; .byte 0
s_132:
        .ascii "check"; .byte 0
s_133:
        .ascii "trainman"; .byte 0
s_134:
        .ascii "vatman"; .byte 0
s_135:
        .ascii "show"; .byte 0
s_136:
        .ascii "meta"; .byte 0
s_137:
        .ascii "name:"; .byte 0
s_138:
        .ascii "  type:"; .byte 0
s_139:
        .ascii "  what:"; .byte 0
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_141:
        .ascii "run"; .byte 0
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_143:
        .ascii "readme"; .byte 0
s_144:
        .ascii "text"; .byte 0
s_145:
        .ascii "what this is"; .byte 0
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_147:
        .ascii "rules"; .byte 0
s_148:
        .ascii "the rules of the system"; .byte 0
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_150:
        .ascii "hello"; .byte 0
s_151:
        .ascii "app"; .byte 0
s_152:
        .ascii "a greeting"; .byte 0
s_153:
        .ascii "primes"; .byte 0
s_154:
        .ascii "the primes below 100"; .byte 0
s_155:
        .ascii "fib"; .byte 0
s_156:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_157:
        .ascii "total"; .byte 0
s_158:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_159:
        .ascii "hanoi"; .byte 0
s_160:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_161:
        .ascii "sort"; .byte 0
s_162:
        .ascii "the letters of a text put in order"; .byte 0
s_163:
        .ascii "bits"; .byte 0
s_164:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_165:
        .ascii "what was typed, said back"; .byte 0
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_167:
        .ascii "Cabinet: "; .byte 0
s_168:
        .ascii " objects. Type 'help'."; .byte 0
s_169:
        .ascii "Trainman holds "; .byte 0
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_171:
        .ascii "ninux> "; .byte 0
s_172:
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
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
