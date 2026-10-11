# Seed.asmo for OpenRISC 1000
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        l.movhi r0, 0
        l.movhi r1, hi(boot_stack_top)
        l.ori r1, r1, lo(boot_stack_top)
        l.jal f___start
        l.nop
halted:
        l.j halted
        l.nop
f___start:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.jal f_main
        l.nop
        l.j halted
        l.nop
f___putc:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
L1:
        l.movhi r11, 0x9000
        l.ori r11, r11, 0x5
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L2
        l.nop
        l.j L1
        l.nop
L2:
        l.movhi r11, 0x9000
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f___getc:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.movhi r11, 0x9000
        l.ori r11, r11, 0x5
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L3
        l.nop
        l.addi r11, r0, -1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L3:
        l.movhi r11, 0x9000
        l.lbz r11, 0(r11)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_puts:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
L5:
        l.lwz r11, 8(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L6
        l.nop
        l.lwz r11, 8(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw 8(r2), r11
        l.j L5
        l.nop
L6:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_nl:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r11, r0, 13
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_say:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_nl
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_putn:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L7
        l.nop
        l.addi r11, r0, 45
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, 8(r2)
        l.sub r11, r0, r11
        l.sw 8(r2), r11
L7:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L9
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
L9:
        l.addi r11, r0, 48
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r15, r12, r11
        l.mul r15, r15, r11
        l.sub r11, r12, r15
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_same:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
L11:
        l.lwz r11, 12(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L13
        l.nop
        l.lwz r11, 12(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L13:
        l.sfeq r11, r0
        l.bf L12
        l.nop
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw 12(r2), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw 8(r2), r11
        l.j L11
        l.nop
L12:
        l.lwz r11, 12(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_length:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.addi r11, r0, 0
        l.sw -4(r2), r11
L14:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L15
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L14
        l.nop
L15:
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_pad:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_length
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.lwz r11, 8(r2)
        l.sw -8(r2), r11
L16:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L18
        l.nop
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
L17:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L16
        l.nop
L18:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_put:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L19
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L19:
        l.movhi r11, hi(b_CAB)
        l.ori r11, r11, lo(b_CAB)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 24(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.sw 0(r13), r11
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_find:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -12
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.sw -12(r2), r11
L21:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L23
        l.nop
        l.movhi r11, hi(b_CAB)
        l.ori r11, r11, lo(b_CAB)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L24
        l.nop
        l.lwz r11, -8(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L24:
L22:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L21
        l.nop
L23:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_run:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L26
        l.nop
        l.lwz r11, 12(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_1)
        l.ori r11, r11, lo(s_1)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L26:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.jalr r11
        l.nop
        l.addi r1, r1, 4
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_hello:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.movhi r11, hi(s_2)
        l.ori r11, r11, lo(s_2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_0)
        l.ori r11, r11, lo(s_0)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_3)
        l.ori r11, r11, lo(s_3)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_primes:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -16
        l.movhi r11, hi(s_4)
        l.ori r11, r11, lo(s_4)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 2
        l.sw -4(r2), r11
        l.addi r11, r0, 100
        l.sw -16(r2), r11
L28:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L30
        l.nop
        l.addi r11, r0, 2
        l.sw -8(r2), r11
        l.addi r11, r0, 1
        l.sw -12(r2), r11
L31:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfles r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L32
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r15, r12, r11
        l.mul r15, r15, r11
        l.sub r11, r12, r15
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L33
        l.nop
        l.addi r11, r0, 0
        l.sw -12(r2), r11
        l.j L32
        l.nop
L33:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L31
        l.nop
L32:
        l.lwz r11, -12(r2)
        l.sfeq r11, r0
        l.bf L35
        l.nop
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
L35:
L29:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L28
        l.nop
L30:
        l.jal f_nl
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_fib:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -20
        l.movhi r11, hi(s_5)
        l.ori r11, r11, lo(s_5)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.addi r11, r0, 1
        l.sw -8(r2), r11
        l.addi r11, r0, 0
        l.sw -12(r2), r11
        l.addi r11, r0, 23
        l.sw -20(r2), r11
L37:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L39
        l.nop
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.lwz r11, -8(r2)
        l.sw -4(r2), r11
        l.lwz r11, -16(r2)
        l.sw -8(r2), r11
L38:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L37
        l.nop
L39:
        l.jal f_nl
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_total:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -12
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.addi r11, r0, 1
        l.sw -8(r2), r11
        l.addi r11, r0, 101
        l.sw -12(r2), r11
L40:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L42
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
L41:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L40
        l.nop
L42:
        l.movhi r11, hi(s_6)
        l.ori r11, r11, lo(s_6)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.jal f_nl
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_move:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L43
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L43:
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_move
        l.nop
        l.addi r1, r1, 16
        l.movhi r13, hi(g_MOVES)
        l.ori r13, r13, lo(g_MOVES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.movhi r13, hi(g_MOVES)
        l.ori r13, r13, lo(g_MOVES)
        l.sw 0(r13), r11
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_move
        l.nop
        l.addi r1, r1, 16
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_hanoi:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r11, r0, 0
        l.movhi r13, hi(g_MOVES)
        l.ori r13, r13, lo(g_MOVES)
        l.sw 0(r13), r11
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_move
        l.nop
        l.addi r1, r1, 16
        l.movhi r11, hi(s_7)
        l.ori r11, r11, lo(s_7)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r13, hi(g_MOVES)
        l.ori r13, r13, lo(g_MOVES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_8)
        l.ori r11, r11, lo(s_8)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_sort:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -28
        l.lwz r11, 8(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L45
        l.nop
        l.movhi r11, hi(s_9)
        l.ori r11, r11, lo(s_9)
        l.sw 8(r2), r11
L45:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_length
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 31
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L47
        l.nop
        l.addi r11, r0, 31
        l.sw -4(r2), r11
L47:
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.sw -20(r2), r11
L49:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L51
        l.nop
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L50:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L49
        l.nop
L51:
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.sw -24(r2), r11
L52:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L54
        l.nop
        l.addi r11, r0, 0
        l.sw -12(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -28(r2), r11
L55:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L57
        l.nop
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L58
        l.nop
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.sw -16(r2), r11
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L58:
L56:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L55
        l.nop
L57:
L53:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L52
        l.nop
L54:
        l.movhi r11, hi(s_10)
        l.ori r11, r11, lo(s_10)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(b_WORK)
        l.ori r11, r11, lo(b_WORK)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_11)
        l.ori r11, r11, lo(s_11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_bits:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -16
        l.addi r11, r0, 7
        l.sw -4(r2), r11
        l.addi r11, r0, -6
        l.sw -8(r2), r11
        l.addi r11, r0, 12
        l.sw -12(r2), r11
        l.addi r11, r0, 30000
        l.sw -16(r2), r11
        l.movhi r11, hi(s_12)
        l.ori r11, r11, lo(s_12)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_13)
        l.ori r11, r11, lo(s_13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_14)
        l.ori r11, r11, lo(s_14)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sll r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_15)
        l.ori r11, r11, lo(s_15)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 9
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sra r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_16)
        l.ori r11, r11, lo(s_16)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_17)
        l.ori r11, r11, lo(s_17)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r15, r12, r11
        l.mul r15, r15, r11
        l.sub r11, r12, r15
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_18)
        l.ori r11, r11, lo(s_18)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_19)
        l.ori r11, r11, lo(s_19)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.xori r11, r11, -1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_3)
        l.ori r11, r11, lo(s_3)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_echo:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_free_place:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.movhi r11, hi(b_SLOTS)
        l.ori r11, r11, lo(b_SLOTS)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_USED)
        l.ori r13, r13, lo(g_USED)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 15
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, -16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_room:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.movhi r11, 0x4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 256
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L60
        l.nop
        l.movhi r11, hi(s_20)
        l.ori r11, r11, lo(s_20)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L60:
        l.movhi r11, hi(s_21)
        l.ori r11, r11, lo(s_21)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_free_place
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(b_SLOTS)
        l.ori r11, r11, lo(b_SLOTS)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, 0x4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_free_place
        l.nop
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_23)
        l.ori r11, r11, lo(s_23)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_hexin:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -16
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.addi r11, r0, 0
        l.sw -8(r2), r11
L62:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L63
        l.nop
        l.jal f___getc
        l.nop
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L64
        l.nop
        l.j L62
        l.nop
L64:
        l.addi r11, r0, -1
        l.sw -16(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 48
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L68
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 57
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfles r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L68:
        l.sfeq r11, r0
        l.bf L66
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 48
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L67
        l.nop
L66:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 97
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L71
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 102
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfles r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L71:
        l.sfeq r11, r0
        l.bf L69
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 87
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L70
        l.nop
L69:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 65
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L74
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 70
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfles r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L74:
        l.sfeq r11, r0
        l.bf L72
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 55
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L73
        l.nop
L72:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 46
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L75
        l.nop
        l.addi r11, r0, -1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L75:
L73:
L70:
L67:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L77
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
L77:
        l.j L62
        l.nop
L63:
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_load:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -28
        l.movhi r11, 0x4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 256
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L79
        l.nop
        l.jal f_room
        l.nop
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L79:
        l.jal f_free_place
        l.nop
        l.sw -4(r2), r11
        l.addi r11, r0, 40
        l.sw -8(r2), r11
        l.movhi r11, hi(s_24)
        l.ori r11, r11, lo(s_24)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.sw -12(r2), r11
L81:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L82
        l.nop
        l.jal f_hexin
        l.nop
        l.sw -28(r2), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L83
        l.nop
        l.movhi r11, hi(s_25)
        l.ori r11, r11, lo(s_25)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L83:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L81
        l.nop
L82:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -16(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -20(r2), r11
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 79
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L85
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 77
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L85
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 83
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L85
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 65
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L85
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L85:
        l.sw -24(r2), r11
        l.lwz r11, -24(r2)
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_SLOTS)
        l.ori r11, r11, lo(b_SLOTS)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, 0x4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfles r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L86:
        l.sw -24(r2), r11
L87:
        l.jal f_hexin
        l.nop
        l.sw -28(r2), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L89
        l.nop
        l.j L88
        l.nop
L89:
        l.lwz r11, -24(r2)
        l.sfeq r11, r0
        l.bf L93
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L93:
        l.sfeq r11, r0
        l.bf L91
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L91:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L87
        l.nop
L88:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L96
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L96:
        l.sfeq r11, r0
        l.bf L94
        l.nop
        l.movhi r11, hi(s_26)
        l.ori r11, r11, lo(s_26)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L94:
L97:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L98
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L97
        l.nop
L98:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 24
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 28
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_SLOTS)
        l.ori r11, r11, lo(b_SLOTS)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.movhi r13, hi(g_USED)
        l.ori r13, r13, lo(g_USED)
        l.sw 0(r13), r11
        l.movhi r11, hi(s_27)
        l.ori r11, r11, lo(s_27)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_28)
        l.ori r11, r11, lo(s_28)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_29)
        l.ori r11, r11, lo(s_29)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_listing:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -12
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.sw -12(r2), r11
L99:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L101
        l.nop
        l.movhi r11, hi(b_CAB)
        l.ori r11, r11, lo(b_CAB)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.movhi r11, hi(s_30)
        l.ori r11, r11, lo(s_30)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_pad
        l.nop
        l.addi r1, r1, 8
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_pad
        l.nop
        l.addi r1, r1, 8
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
L100:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L99
        l.nop
L101:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_selftest:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -12
        l.movhi r11, hi(s_31)
        l.ori r11, r11, lo(s_31)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.sw -12(r2), r11
L102:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L104
        l.nop
        l.movhi r11, hi(b_CAB)
        l.ori r11, r11, lo(b_CAB)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L107
        l.nop
        l.lwz r11, -8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_32)
        l.ori r11, r11, lo(s_32)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L107:
        l.sfeq r11, r0
        l.bf L105
        l.nop
        l.movhi r11, hi(s_30)
        l.ori r11, r11, lo(s_30)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_pad
        l.nop
        l.addi r1, r1, 8
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_33)
        l.ori r11, r11, lo(s_33)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_run
        l.nop
        l.addi r1, r1, 8
L105:
L103:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L102
        l.nop
L104:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_readline:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.addi r11, r0, 0
        l.sw -4(r2), r11
L108:
        l.jal f___getc
        l.nop
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L110
        l.nop
        l.j L108
        l.nop
L110:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 13
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L112
        l.nop
        l.j L109
        l.nop
L112:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L116
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 127
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L116:
        l.sfeq r11, r0
        l.bf L114
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L117
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -4(r2), r11
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
L117:
        l.j L108
        l.nop
L114:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L121
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 78
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L121:
        l.sfeq r11, r0
        l.bf L119
        l.nop
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
L119:
        l.j L108
        l.nop
L109:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.jal f_nl
        l.nop
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_command:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -12
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.sw -4(r2), r11
L122:
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L124
        l.nop
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L124:
        l.sfeq r11, r0
        l.bf L123
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L122
        l.nop
L123:
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L125
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
L127:
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L128
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L127
        l.nop
L128:
L125:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L129
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L129:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_34)
        l.ori r11, r11, lo(s_34)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L131
        l.nop
        l.movhi r11, hi(s_35)
        l.ori r11, r11, lo(s_35)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_36)
        l.ori r11, r11, lo(s_36)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_37)
        l.ori r11, r11, lo(s_37)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_38)
        l.ori r11, r11, lo(s_38)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_39)
        l.ori r11, r11, lo(s_39)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_40)
        l.ori r11, r11, lo(s_40)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_41)
        l.ori r11, r11, lo(s_41)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_42)
        l.ori r11, r11, lo(s_42)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L131:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_43)
        l.ori r11, r11, lo(s_43)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L133
        l.nop
        l.jal f_listing
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L133:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_44)
        l.ori r11, r11, lo(s_44)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L135
        l.nop
        l.jal f_selftest
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L135:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_45)
        l.ori r11, r11, lo(s_45)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L137
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L137:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_46)
        l.ori r11, r11, lo(s_46)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L139
        l.nop
        l.jal f_room
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L139:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_47)
        l.ori r11, r11, lo(s_47)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L141
        l.nop
        l.jal f_load
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L141:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_48)
        l.ori r11, r11, lo(s_48)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfne r11, r0
        l.bf L145
        l.nop
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_49)
        l.ori r11, r11, lo(s_49)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
L145:
        l.sfeq r11, r0
        l.bf L143
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_find
        l.nop
        l.addi r1, r1, 4
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L146
        l.nop
        l.movhi r11, hi(s_50)
        l.ori r11, r11, lo(s_50)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L147
        l.nop
L146:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_49)
        l.ori r11, r11, lo(s_49)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L148
        l.nop
        l.movhi r11, hi(s_51)
        l.ori r11, r11, lo(s_51)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_52)
        l.ori r11, r11, lo(s_52)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_53)
        l.ori r11, r11, lo(s_53)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L149
        l.nop
L148:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L150
        l.nop
        l.movhi r11, hi(s_54)
        l.ori r11, r11, lo(s_54)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L151
        l.nop
L150:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
L151:
L149:
L147:
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L143:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.sw -8(r2), r11
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_55)
        l.ori r11, r11, lo(s_55)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L152
        l.nop
        l.lwz r11, -4(r2)
        l.sw -8(r2), r11
L154:
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L156
        l.nop
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L156:
        l.sfeq r11, r0
        l.bf L155
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L154
        l.nop
L155:
        l.lwz r11, -4(r2)
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L157
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
L157:
L152:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_find
        l.nop
        l.addi r1, r1, 4
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L159
        l.nop
        l.movhi r11, hi(s_56)
        l.ori r11, r11, lo(s_56)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L159:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_run
        l.nop
        l.addi r1, r1, 8
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_main:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.movhi r11, hi(s_57)
        l.ori r11, r11, lo(s_57)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_58)
        l.ori r11, r11, lo(s_58)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_59)
        l.ori r11, r11, lo(s_59)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_60)
        l.ori r11, r11, lo(s_60)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_61)
        l.ori r11, r11, lo(s_61)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_58)
        l.ori r11, r11, lo(s_58)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_62)
        l.ori r11, r11, lo(s_62)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_63)
        l.ori r11, r11, lo(s_63)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_64)
        l.ori r11, r11, lo(s_64)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_66)
        l.ori r11, r11, lo(s_66)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_hello)
        l.ori r11, r11, lo(f_hello)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_67)
        l.ori r11, r11, lo(s_67)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_68)
        l.ori r11, r11, lo(s_68)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_primes)
        l.ori r11, r11, lo(f_primes)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_69)
        l.ori r11, r11, lo(s_69)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_70)
        l.ori r11, r11, lo(s_70)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_fib)
        l.ori r11, r11, lo(f_fib)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_71)
        l.ori r11, r11, lo(s_71)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_72)
        l.ori r11, r11, lo(s_72)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_total)
        l.ori r11, r11, lo(f_total)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_73)
        l.ori r11, r11, lo(s_73)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_74)
        l.ori r11, r11, lo(s_74)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_hanoi)
        l.ori r11, r11, lo(f_hanoi)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_75)
        l.ori r11, r11, lo(s_75)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_76)
        l.ori r11, r11, lo(s_76)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_sort)
        l.ori r11, r11, lo(f_sort)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_77)
        l.ori r11, r11, lo(s_77)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_78)
        l.ori r11, r11, lo(s_78)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_bits)
        l.ori r11, r11, lo(f_bits)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_32)
        l.ori r11, r11, lo(s_32)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_79)
        l.ori r11, r11, lo(s_79)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(f_echo)
        l.ori r11, r11, lo(f_echo)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.jal f_nl
        l.nop
        l.movhi r11, hi(s_80)
        l.ori r11, r11, lo(s_80)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_0)
        l.ori r11, r11, lo(s_0)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_81)
        l.ori r11, r11, lo(s_81)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_82)
        l.ori r11, r11, lo(s_82)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.jal f_selftest
        l.nop
L161:
        l.movhi r11, hi(s_83)
        l.ori r11, r11, lo(s_83)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_readline
        l.nop
        l.jal f_command
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L163
        l.nop
        l.j L162
        l.nop
L163:
        l.j L161
        l.nop
L162:
        l.movhi r11, hi(s_84)
        l.ori r11, r11, lo(s_84)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j halted
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
        .balign 8
s_0:
        .ascii "OpenRISC 1000"; .byte 0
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
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_21:
        .ascii "An object that comes now is to lie at "; .byte 0
s_22:
        .ascii "; "; .byte 0
s_23:
        .ascii " bytes are free."; .byte 0
s_24:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_25:
        .ascii "That was too short to be an object."; .byte 0
s_26:
        .ascii "Not taken: not an object made for this machine and this place (ask `room`), or the cabinet is full."; .byte 0
s_27:
        .ascii "Taken into the cabinet: "; .byte 0
s_28:
        .ascii ", "; .byte 0
s_29:
        .ascii " bytes."; .byte 0
s_30:
        .ascii "  "; .byte 0
s_31:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_32:
        .ascii "echo"; .byte 0
s_33:
        .byte 0
s_34:
        .ascii "help"; .byte 0
s_35:
        .ascii "list            the objects of the cabinet"; .byte 0
s_36:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_37:
        .ascii "meta NAME       its META"; .byte 0
s_38:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_39:
        .ascii "selftest        every program called"; .byte 0
s_40:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_41:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_42:
        .ascii "off             the machine stops"; .byte 0
s_43:
        .ascii "list"; .byte 0
s_44:
        .ascii "selftest"; .byte 0
s_45:
        .ascii "off"; .byte 0
s_46:
        .ascii "room"; .byte 0
s_47:
        .ascii "load"; .byte 0
s_48:
        .ascii "show"; .byte 0
s_49:
        .ascii "meta"; .byte 0
s_50:
        .ascii "No such object in the cabinet."; .byte 0
s_51:
        .ascii "name:"; .byte 0
s_52:
        .ascii "  type:"; .byte 0
s_53:
        .ascii "  what:"; .byte 0
s_54:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_55:
        .ascii "run"; .byte 0
s_56:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_57:
        .ascii "readme"; .byte 0
s_58:
        .ascii "text"; .byte 0
s_59:
        .ascii "what this is"; .byte 0
s_60:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_61:
        .ascii "rules"; .byte 0
s_62:
        .ascii "the rules of the system"; .byte 0
s_63:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_64:
        .ascii "hello"; .byte 0
s_65:
        .ascii "app"; .byte 0
s_66:
        .ascii "a greeting"; .byte 0
s_67:
        .ascii "primes"; .byte 0
s_68:
        .ascii "the primes below 100"; .byte 0
s_69:
        .ascii "fib"; .byte 0
s_70:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_71:
        .ascii "total"; .byte 0
s_72:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_73:
        .ascii "hanoi"; .byte 0
s_74:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_75:
        .ascii "sort"; .byte 0
s_76:
        .ascii "the letters of a text put in order"; .byte 0
s_77:
        .ascii "bits"; .byte 0
s_78:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_79:
        .ascii "what was typed, said back"; .byte 0
s_80:
        .ascii "NinuxOS seed 0.2 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_81:
        .ascii "Cabinet: "; .byte 0
s_82:
        .ascii " objects. Type 'help'."; .byte 0
s_83:
        .ascii "ninux> "; .byte 0
s_84:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
