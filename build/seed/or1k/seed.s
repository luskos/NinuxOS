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
        l.addi r11, r0, 2
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.sw 0(r13), r11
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
f_tm_puts:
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
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_tm_putn:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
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
        l.bf L7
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
L7:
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
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_tm_nl:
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
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
f_tm_head:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r11, r0, 32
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
f_tm_seal:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23374
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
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
f_tm_write:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23374
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, 24(r2)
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
        l.lwz r11, 24(r2)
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
        l.lwz r11, 24(r2)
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
        l.lwz r11, 24(r2)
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
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23886
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, 24(r2)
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
f_tm_fill:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.lwz r11, 12(r2)
        l.sw -8(r2), r11
L9:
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
        l.bf L11
        l.nop
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L10:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L9
        l.nop
L11:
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
f_tm_start:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 12(r2)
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
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.sw 0(r13), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, -16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.sw 0(r13), r11
        l.addi r11, r0, 0
        l.movhi r13, hi(g_TM_FAULTS)
        l.ori r13, r13, lo(g_TM_FAULTS)
        l.sw 0(r13), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L12
        l.nop
        l.addi r11, r0, 0
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.sw 0(r13), r11
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L12:
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 229
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_fill
        l.nop
        l.addi r1, r1, 12
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_write
        l.nop
        l.addi r1, r1, 20
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
f_tm_inside:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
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
f_tm_holds:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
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
f_tm_sound:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -4(r2), r11
        l.lwz r11, 8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23374
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L16
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L16:
        l.sfeq r11, r0
        l.bf L14
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L14:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L19
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L19:
        l.sfeq r11, r0
        l.bf L17
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L17:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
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
        l.bf L20
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23886
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L20:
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
f_tm_next:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_sound
        l.nop
        l.addi r1, r1, 4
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
        l.bf L23
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L23:
        l.sfeq r11, r0
        l.bf L21
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L21:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw 8(r2), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L24
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L24:
        l.lwz r11, 8(r2)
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
f_tm_find:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L26:
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -4(r2), r11
L28:
        l.lwz r11, -4(r2)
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
        l.bf L29
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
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
        l.bf L32
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L32:
        l.sfeq r11, r0
        l.bf L30
        l.nop
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L30:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.j L28
        l.nop
L29:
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
f_tm_free:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -8(r2), r11
L33:
        l.lwz r11, -8(r2)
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
        l.bf L35
        l.nop
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
L35:
        l.sfeq r11, r0
        l.bf L34
        l.nop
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L36
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
L36:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.j L33
        l.nop
L34:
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
f_tm_largest:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -8(r2), r11
L38:
        l.lwz r11, -8(r2)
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
        l.bf L40
        l.nop
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
L40:
        l.sfeq r11, r0
        l.bf L39
        l.nop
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
        l.sfne r11, r0
        l.bf L44
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L44:
L43:
        l.sfeq r11, r0
        l.bf L41
        l.nop
        l.lwz r11, -8(r2)
        l.sw -4(r2), r11
L41:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.j L38
        l.nop
L39:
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
f_tm_may:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.jal f_tm_free
        l.nop
        l.sw -4(r2), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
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
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L45:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4096
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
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
        l.bf L47
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L47:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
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
f_tm_give:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -32
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L51
        l.nop
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L51
        l.nop
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L51
        l.nop
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_may
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L51:
        l.sfeq r11, r0
        l.bf L49
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L49:
        l.jal f_tm_head
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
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
        l.sw -4(r2), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -8(r2), r11
L52:
        l.lwz r11, -8(r2)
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
        l.bf L53
        l.nop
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L56
        l.nop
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
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L56
        l.nop
        l.lwz r11, 8(r2)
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
        l.bf L57
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L57:
L56:
        l.sfeq r11, r0
        l.bf L54
        l.nop
        l.j L53
        l.nop
L54:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.j L52
        l.nop
L53:
        l.lwz r11, -8(r2)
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
        l.bf L58
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L58:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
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
        l.lwz r11, -12(r2)
        l.sw -4(r2), r11
L60:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.sw -16(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -20(r2), r11
        l.addi r11, r0, 0
        l.sw -24(r2), r11
        l.addi r11, r0, 0
        l.sw -28(r2), r11
        l.lwz r11, -20(r2)
        l.sw -32(r2), r11
L62:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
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
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 229
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L65
        l.nop
        l.addi r11, r0, 1
        l.sw -24(r2), r11
L65:
L63:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -28(r2), r11
        l.j L62
        l.nop
L64:
        l.lwz r11, -24(r2)
        l.sfeq r11, r0
        l.bf L67
        l.nop
        l.movhi r13, hi(g_TM_FAULTS)
        l.ori r13, r13, lo(g_TM_FAULTS)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.movhi r13, hi(g_TM_FAULTS)
        l.ori r13, r13, lo(g_TM_FAULTS)
        l.sw 0(r13), r11
        l.movhi r11, hi(s_1)
        l.ori r11, r11, lo(s_1)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
L67:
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
        l.bf L69
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_write
        l.nop
        l.addi r1, r1, 20
L69:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_write
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_head
        l.nop
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_fill
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -16(r2)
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
f_tm_take:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -20
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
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
        l.sfne r11, r0
        l.bf L73
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L73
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L73:
        l.sfeq r11, r0
        l.bf L71
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L71:
        l.lwz r11, -4(r2)
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -12(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L76
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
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
        l.bf L76
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_sound
        l.nop
        l.addi r1, r1, 4
L76:
        l.sfeq r11, r0
        l.bf L74
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
L74:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L79
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23886
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L79:
        l.sfeq r11, r0
        l.bf L77
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -20(r2), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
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
        l.bf L82
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_sound
        l.nop
        l.addi r1, r1, 4
        l.sfeq r11, r0
        l.bf L82
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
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
L82:
        l.sfeq r11, r0
        l.bf L80
        l.nop
        l.lwz r11, -20(r2)
        l.sw -8(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
L80:
L77:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 229
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_fill
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_write
        l.nop
        l.addi r1, r1, 20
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
f_tm_hand:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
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
        l.sfne r11, r0
        l.bf L85
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L85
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L85
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L85:
        l.sfeq r11, r0
        l.bf L83
        l.nop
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
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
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
f_tm_lock:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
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
        l.sfne r11, r0
        l.bf L88
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L88
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L88:
        l.sfeq r11, r0
        l.bf L86
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L86:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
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
f_tm_whose:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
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
        l.bf L89
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L89:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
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
f_tm_off:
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
L91:
        l.lwz r11, -8(r2)
        l.sfeq r11, r0
        l.bf L93
        l.nop
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
L93:
        l.sfeq r11, r0
        l.bf L92
        l.nop
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -12(r2), r11
L94:
        l.lwz r11, -12(r2)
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
        l.bf L95
        l.nop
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
        l.lwz r11, 12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L98
        l.nop
        l.lwz r11, 8(r2)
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
        l.bf L99
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L99:
L98:
        l.sfeq r11, r0
        l.bf L96
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_take
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.addi r11, r0, 1
        l.sw -8(r2), r11
        l.j L95
        l.nop
L96:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -12(r2), r11
        l.j L94
        l.nop
L95:
        l.j L91
        l.nop
L92:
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
f_tm_leave:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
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
        l.bf L100
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L100:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_off
        l.nop
        l.addi r1, r1, 8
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
f_tm_end_call:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 8(r2)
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
        l.bf L102
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L102:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_off
        l.nop
        l.addi r1, r1, 8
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
f_tm_list:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L104
        l.nop
        l.movhi r11, hi(s_2)
        l.ori r11, r11, lo(s_2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L104:
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -4(r2), r11
L106:
        l.lwz r11, -4(r2)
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
        l.movhi r11, hi(s_3)
        l.ori r11, r11, lo(s_3)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_4)
        l.ori r11, r11, lo(s_4)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_5)
        l.ori r11, r11, lo(s_5)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L108
        l.nop
        l.movhi r11, hi(s_6)
        l.ori r11, r11, lo(s_6)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.j L109
        l.nop
L108:
        l.movhi r11, hi(s_7)
        l.ori r11, r11, lo(s_7)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L110
        l.nop
        l.movhi r11, hi(s_8)
        l.ori r11, r11, lo(s_8)
        l.j L111
        l.nop
L110:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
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
        l.movhi r11, hi(s_9)
        l.ori r11, r11, lo(s_9)
        l.j L113
        l.nop
L112:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L114
        l.nop
        l.movhi r11, hi(s_10)
        l.ori r11, r11, lo(s_10)
        l.j L115
        l.nop
L114:
        l.movhi r11, hi(s_11)
        l.ori r11, r11, lo(s_11)
L115:
L113:
L111:
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L116
        l.nop
        l.movhi r11, hi(s_12)
        l.ori r11, r11, lo(s_12)
        l.j L117
        l.nop
L116:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L118
        l.nop
        l.movhi r11, hi(s_13)
        l.ori r11, r11, lo(s_13)
        l.j L119
        l.nop
L118:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L120
        l.nop
        l.movhi r11, hi(s_14)
        l.ori r11, r11, lo(s_14)
        l.j L121
        l.nop
L120:
        l.lwz r11, -8(r2)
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
        l.sfeq r11, r0
        l.bf L122
        l.nop
        l.movhi r11, hi(s_15)
        l.ori r11, r11, lo(s_15)
        l.j L123
        l.nop
L122:
        l.movhi r11, hi(s_16)
        l.ori r11, r11, lo(s_16)
L123:
L121:
L119:
L117:
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
L109:
        l.jal f_tm_nl
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.j L106
        l.nop
L107:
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
f_tm_check:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -32
        l.addi r11, r0, 0
        l.sw -4(r2), r11
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.sw -12(r2), r11
L124:
        l.lwz r11, -12(r2)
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
        l.bf L126
        l.nop
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
L126:
        l.sfeq r11, r0
        l.bf L125
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -16(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_sound
        l.nop
        l.addi r1, r1, 4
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
        l.bf L127
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.movhi r11, hi(s_17)
        l.ori r11, r11, lo(s_17)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23374
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L131
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_seal
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L131:
        l.sfeq r11, r0
        l.bf L129
        l.nop
        l.movhi r11, hi(s_18)
        l.ori r11, r11, lo(s_18)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
        l.lwz r11, -4(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L129:
        l.movhi r11, hi(s_19)
        l.ori r11, r11, lo(s_19)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_20)
        l.ori r11, r11, lo(s_20)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
        l.j L128
        l.nop
L127:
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L132
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.sw -20(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.sw -24(r2), r11
        l.addi r11, r0, 0
        l.sw -28(r2), r11
        l.lwz r11, -24(r2)
        l.sw -32(r2), r11
L134:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L136
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 229
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L137
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.movhi r11, hi(s_21)
        l.ori r11, r11, lo(s_21)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_FROM)
        l.ori r13, r13, lo(g_TM_FROM)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
        l.j L136
        l.nop
L137:
L135:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -28(r2), r11
        l.j L134
        l.nop
L136:
L132:
L128:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_next
        l.nop
        l.addi r1, r1, 4
        l.sw -12(r2), r11
        l.j L124
        l.nop
L125:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L139
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.movhi r11, hi(s_23)
        l.ori r11, r11, lo(s_23)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_nl
        l.nop
L139:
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
f_vt_at:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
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
f_vt_new:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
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
        l.bf L141
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L141:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 31574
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
        l.lwz r11, 8(r2)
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
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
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
f_vt_set:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -4
        l.lwz r11, 24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 16(r2)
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
        l.lwz r11, 12(r2)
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
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, 20(r2)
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
f_vt_put:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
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
f_vt_get:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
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
f_vt_row:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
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
        l.sfne r11, r0
        l.bf L145
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L145:
        l.sfeq r11, r0
        l.bf L143
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L143:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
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
        l.bf L148
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L148:
        l.sfeq r11, r0
        l.bf L146
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L146:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.div r11, r12, r11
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
f_vt_check:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -40
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L151
        l.nop
        l.lwz r11, -8(r2)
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
        l.bf L151
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L151
        l.nop
        l.lwz r11, 8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 31574
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L151:
        l.sfeq r11, r0
        l.bf L149
        l.nop
        l.addi r11, r0, -1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L149:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L154
        l.nop
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfgts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L154:
        l.sfeq r11, r0
        l.bf L152
        l.nop
        l.addi r11, r0, -1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L152:
        l.addi r11, r0, 0
        l.sw -16(r2), r11
        l.lwz r11, -12(r2)
        l.sw -40(r2), r11
L155:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -40(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L157
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -20(r2), r11
        l.lwz r11, -20(r2)
        l.lwz r11, 0(r11)
        l.sw -24(r2), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -28(r2), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -32(r2), r11
        l.lwz r11, -24(r2)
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
        l.sfne r11, r0
        l.bf L160
        l.nop
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 15
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L160:
        l.sfeq r11, r0
        l.bf L158
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L158:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L161
        l.nop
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
        l.sfne r11, r0
        l.bf L165
        l.nop
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfne r11, r0
        l.bf L165
        l.nop
        l.lwz r11, -32(r2)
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
        l.sfne r11, r0
        l.bf L165
        l.nop
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L165:
        l.sfeq r11, r0
        l.bf L163
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L163:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L168
        l.nop
        l.lwz r11, -28(r2)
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
        l.sfne r11, r0
        l.bf L169
        l.nop
        l.lwz r11, -32(r2)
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
L169:
L168:
        l.sfeq r11, r0
        l.bf L166
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L166:
L161:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L170
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_row
        l.nop
        l.addi r1, r1, 12
        l.sw -36(r2), r11
        l.lwz r11, -36(r2)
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
        l.bf L174
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_row
        l.nop
        l.addi r1, r1, 12
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L174:
        l.sfeq r11, r0
        l.bf L172
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L172:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 14
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L177
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_row
        l.nop
        l.addi r1, r1, 12
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L177:
        l.sfeq r11, r0
        l.bf L175
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L175:
L170:
L156:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.j L155
        l.nop
L157:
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
f_vt_work:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -40
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.lwz r11, 0(r11)
        l.sw -8(r2), r11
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
        l.bf L178
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L178:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L180
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L180:
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.sw -12(r2), r11
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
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
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.sw -16(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L182
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -24(r2), r11
        l.addi r11, r0, 0
        l.sw -28(r2), r11
        l.lwz r11, 16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_row
        l.nop
        l.addi r1, r1, 12
        l.sw -40(r2), r11
L184:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -40(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L186
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -32(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 14
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L187
        l.nop
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, -1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.sw -32(r2), r11
        l.j L188
        l.nop
L187:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -36(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L189
        l.nop
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.sw -32(r2), r11
        l.j L190
        l.nop
L189:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L191
        l.nop
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.or r11, r12, r11
        l.sw -32(r2), r11
        l.j L192
        l.nop
L191:
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.sw -32(r2), r11
L192:
L190:
L188:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L185:
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -28(r2), r11
        l.j L184
        l.nop
L186:
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L182:
        l.addi r11, r0, 0
        l.sw -20(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L193
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.and r11, r12, r11
        l.sw -20(r2), r11
        l.j L194
        l.nop
L193:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L195
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.or r11, r12, r11
        l.sw -20(r2), r11
        l.j L196
        l.nop
L195:
        l.lwz r11, -8(r2)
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
        l.sfeq r11, r0
        l.bf L197
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.sw -20(r2), r11
        l.j L198
        l.nop
L197:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L199
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, -1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.sw -20(r2), r11
        l.j L200
        l.nop
L199:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L201
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -20(r2), r11
        l.j L202
        l.nop
L201:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 7
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L203
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -20(r2), r11
        l.j L204
        l.nop
L203:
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
        l.sfeq r11, r0
        l.bf L205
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
        l.sfeq r11, r0
        l.bf L207
        l.nop
        l.addi r11, r0, 1
        l.sw -20(r2), r11
L207:
        l.j L206
        l.nop
L205:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -20(r2), r11
        l.lwz r11, -12(r2)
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
        l.bf L209
        l.nop
        l.lwz r11, -16(r2)
        l.sw -20(r2), r11
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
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
f_vt_run:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -36
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_check
        l.nop
        l.addi r1, r1, 4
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
        l.bf L211
        l.nop
        l.movhi r13, hi(g_VT_REFUSED)
        l.ori r13, r13, lo(g_VT_REFUSED)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.movhi r13, hi(g_VT_REFUSED)
        l.ori r13, r13, lo(g_VT_REFUSED)
        l.sw 0(r13), r11
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L211:
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.sw -4(r2), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -8(r2), r11
        l.addi r11, r0, 0
        l.sw -12(r2), r11
        l.lwz r11, 8(r2)
        l.sw -24(r2), r11
L213:
        l.lwz r11, -12(r2)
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
        l.bf L215
        l.nop
        l.addi r11, r0, 0
        l.sw -16(r2), r11
        l.lwz r11, -8(r2)
        l.sw -28(r2), r11
L216:
        l.lwz r11, -16(r2)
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
        l.bf L218
        l.nop
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_work
        l.nop
        l.addi r1, r1, 12
L217:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.j L216
        l.nop
L218:
        l.addi r11, r0, 0
        l.sw -16(r2), r11
        l.lwz r11, -8(r2)
        l.sw -32(r2), r11
L219:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L221
        l.nop
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -20(r2), r11
        l.lwz r11, -20(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L222
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L222:
L220:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.j L219
        l.nop
L221:
        l.addi r11, r0, 0
        l.sw -16(r2), r11
        l.lwz r11, -8(r2)
        l.sw -36(r2), r11
L224:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L226
        l.nop
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -20(r2), r11
        l.lwz r11, -20(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L227
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L227:
L225:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.j L224
        l.nop
L226:
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, 12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L214:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L213
        l.nop
L215:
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
f_vt_name:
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
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L229
        l.nop
        l.movhi r11, hi(s_24)
        l.ori r11, r11, lo(s_24)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L229:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L231
        l.nop
        l.movhi r11, hi(s_25)
        l.ori r11, r11, lo(s_25)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L231:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L233
        l.nop
        l.movhi r11, hi(s_26)
        l.ori r11, r11, lo(s_26)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L233:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L235
        l.nop
        l.movhi r11, hi(s_27)
        l.ori r11, r11, lo(s_27)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L235:
        l.lwz r11, 8(r2)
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
        l.sfeq r11, r0
        l.bf L237
        l.nop
        l.movhi r11, hi(s_28)
        l.ori r11, r11, lo(s_28)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L237:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L239
        l.nop
        l.movhi r11, hi(s_29)
        l.ori r11, r11, lo(s_29)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L239:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L241
        l.nop
        l.movhi r11, hi(s_30)
        l.ori r11, r11, lo(s_30)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L241:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 7
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L243
        l.nop
        l.movhi r11, hi(s_31)
        l.ori r11, r11, lo(s_31)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L243:
        l.lwz r11, 8(r2)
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
        l.sfeq r11, r0
        l.bf L245
        l.nop
        l.movhi r11, hi(s_32)
        l.ori r11, r11, lo(s_32)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L245:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 9
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L247
        l.nop
        l.movhi r11, hi(s_33)
        l.ori r11, r11, lo(s_33)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L247:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L249
        l.nop
        l.movhi r11, hi(s_34)
        l.ori r11, r11, lo(s_34)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L249:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L251
        l.nop
        l.movhi r11, hi(s_35)
        l.ori r11, r11, lo(s_35)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L251:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L253
        l.nop
        l.movhi r11, hi(s_36)
        l.ori r11, r11, lo(s_36)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L253:
        l.lwz r11, 8(r2)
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
        l.bf L255
        l.nop
        l.movhi r11, hi(s_37)
        l.ori r11, r11, lo(s_37)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L255:
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 14
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L257
        l.nop
        l.movhi r11, hi(s_38)
        l.ori r11, r11, lo(s_38)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L257:
        l.movhi r11, hi(s_39)
        l.ori r11, r11, lo(s_39)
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
f_vt_list:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -20
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.sw -4(r2), r11
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.sw -20(r2), r11
L259:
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
        l.bf L261
        l.nop
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_at
        l.nop
        l.addi r1, r1, 8
        l.sw -12(r2), r11
        l.lwz r11, -12(r2)
        l.lwz r11, 0(r11)
        l.sw -16(r2), r11
        l.movhi r11, hi(s_40)
        l.ori r11, r11, lo(s_40)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_4)
        l.ori r11, r11, lo(s_4)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_name
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L262
        l.nop
        l.movhi r11, hi(s_41)
        l.ori r11, r11, lo(s_41)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L266
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L266
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 14
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L266:
        l.sfeq r11, r0
        l.bf L264
        l.nop
        l.movhi r11, hi(s_42)
        l.ori r11, r11, lo(s_42)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
L264:
L262:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L267
        l.nop
        l.movhi r11, hi(s_43)
        l.ori r11, r11, lo(s_43)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_puts
        l.nop
        l.addi r1, r1, 4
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
        l.jal f_tm_putn
        l.nop
        l.addi r1, r1, 4
L267:
        l.jal f_tm_nl
        l.nop
L260:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L259
        l.nop
L261:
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
f_puts:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
L269:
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
        l.bf L270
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
        l.j L269
        l.nop
L270:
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
        l.bf L271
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
L271:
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
        l.bf L273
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
L273:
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
L275:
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
        l.bf L277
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
L277:
        l.sfeq r11, r0
        l.bf L276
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
        l.j L275
        l.nop
L276:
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
L278:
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
        l.bf L279
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L278
        l.nop
L279:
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
L280:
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
        l.bf L282
        l.nop
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f___putc
        l.nop
        l.addi r1, r1, 4
L281:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L280
        l.nop
L282:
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
        l.bf L283
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L283:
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
L285:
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
        l.bf L287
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
        l.bf L288
        l.nop
        l.lwz r11, -8(r2)
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L288:
L286:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L285
        l.nop
L287:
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
        l.bf L290
        l.nop
        l.lwz r11, 12(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_44)
        l.ori r11, r11, lo(s_44)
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
L290:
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
        l.movhi r11, hi(s_45)
        l.ori r11, r11, lo(s_45)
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
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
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
        l.movhi r11, hi(s_46)
        l.ori r11, r11, lo(s_46)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 2
        l.sw -4(r2), r11
        l.addi r11, r0, 100
        l.sw -16(r2), r11
L292:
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
        l.bf L294
        l.nop
        l.addi r11, r0, 2
        l.sw -8(r2), r11
        l.addi r11, r0, 1
        l.sw -12(r2), r11
L295:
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
        l.bf L296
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
        l.bf L297
        l.nop
        l.addi r11, r0, 0
        l.sw -12(r2), r11
        l.j L296
        l.nop
L297:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L295
        l.nop
L296:
        l.lwz r11, -12(r2)
        l.sfeq r11, r0
        l.bf L299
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
L299:
L293:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L292
        l.nop
L294:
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
        l.movhi r11, hi(s_47)
        l.ori r11, r11, lo(s_47)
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
L301:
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
        l.bf L303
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
L302:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L301
        l.nop
L303:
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
L304:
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
        l.bf L306
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
L305:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L304
        l.nop
L306:
        l.movhi r11, hi(s_48)
        l.ori r11, r11, lo(s_48)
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
        l.bf L307
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L307:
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
        l.movhi r11, hi(s_49)
        l.ori r11, r11, lo(s_49)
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
        l.movhi r11, hi(s_50)
        l.ori r11, r11, lo(s_50)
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
        l.bf L309
        l.nop
        l.movhi r11, hi(s_51)
        l.ori r11, r11, lo(s_51)
        l.sw 8(r2), r11
L309:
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
        l.bf L311
        l.nop
        l.addi r11, r0, 31
        l.sw -4(r2), r11
L311:
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
        l.sw -20(r2), r11
L313:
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
        l.bf L315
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
L314:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L313
        l.nop
L315:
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
L316:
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
        l.bf L318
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
L319:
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
        l.bf L321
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
        l.bf L322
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
L322:
L320:
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -12(r2), r11
        l.j L319
        l.nop
L321:
L317:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L316
        l.nop
L318:
        l.movhi r11, hi(s_52)
        l.ori r11, r11, lo(s_52)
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
        l.movhi r11, hi(s_53)
        l.ori r11, r11, lo(s_53)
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
        l.movhi r11, hi(s_54)
        l.ori r11, r11, lo(s_54)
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
        l.movhi r11, hi(s_55)
        l.ori r11, r11, lo(s_55)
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
        l.movhi r11, hi(s_56)
        l.ori r11, r11, lo(s_56)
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
        l.movhi r11, hi(s_57)
        l.ori r11, r11, lo(s_57)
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
        l.movhi r11, hi(s_58)
        l.ori r11, r11, lo(s_58)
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
        l.movhi r11, hi(s_59)
        l.ori r11, r11, lo(s_59)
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
        l.movhi r11, hi(s_60)
        l.ori r11, r11, lo(s_60)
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
        l.movhi r11, hi(s_61)
        l.ori r11, r11, lo(s_61)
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
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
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
f_room:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -8
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L324
        l.nop
        l.movhi r11, hi(s_62)
        l.ori r11, r11, lo(s_62)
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
L324:
        l.jal f_tm_largest
        l.nop
        l.sw -4(r2), r11
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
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
        l.bf L326
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_holds
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_may
        l.nop
        l.addi r1, r1, 4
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
        l.bf L328
        l.nop
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_may
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
L328:
L326:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 64
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L330
        l.nop
        l.movhi r11, hi(s_63)
        l.ori r11, r11, lo(s_63)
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
L330:
        l.movhi r11, hi(s_64)
        l.ori r11, r11, lo(s_64)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_65)
        l.ori r11, r11, lo(s_65)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_66)
        l.ori r11, r11, lo(s_66)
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
L332:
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
        l.bf L333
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
        l.bf L334
        l.nop
        l.j L332
        l.nop
L334:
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
        l.bf L338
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
L338:
        l.sfeq r11, r0
        l.bf L336
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 48
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L337
        l.nop
L336:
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
        l.bf L341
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
L341:
        l.sfeq r11, r0
        l.bf L339
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 87
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L340
        l.nop
L339:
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
        l.bf L344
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
L344:
        l.sfeq r11, r0
        l.bf L342
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 55
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -16(r2), r11
        l.j L343
        l.nop
L342:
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
        l.bf L345
        l.nop
        l.addi r11, r0, -1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L345:
L343:
L340:
L337:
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
        l.bf L347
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
L347:
        l.j L332
        l.nop
L333:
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
        l.addi r1, r1, -36
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L349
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
L349:
        l.addi r11, r0, 40
        l.sw -4(r2), r11
        l.movhi r11, hi(s_67)
        l.ori r11, r11, lo(s_67)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 0
        l.sw -8(r2), r11
L351:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L352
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
        l.bf L353
        l.nop
        l.movhi r11, hi(s_68)
        l.ori r11, r11, lo(s_68)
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
L353:
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L351
        l.nop
L352:
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.sw -12(r2), r11
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.sw -16(r2), r11
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.bf L355
        l.nop
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.bf L355
        l.nop
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.bf L355
        l.nop
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
L355:
        l.sw -20(r2), r11
        l.lwz r11, -20(r2)
        l.sfeq r11, r0
        l.bf L356
        l.nop
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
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
        l.sfeq r11, r0
        l.bf L356
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L356
        l.nop
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfges r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L356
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
L356:
        l.sw -20(r2), r11
        l.addi r11, r0, 0
        l.sw -24(r2), r11
        l.lwz r11, -20(r2)
        l.sfeq r11, r0
        l.bf L357
        l.nop
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -24(r2), r11
L357:
        l.lwz r11, -24(r2)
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
        l.bf L359
        l.nop
        l.addi r11, r0, 0
        l.sw -32(r2), r11
        l.lwz r11, -4(r2)
        l.sw -36(r2), r11
L361:
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L363
        l.nop
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(b_HEADBUF)
        l.ori r11, r11, lo(b_HEADBUF)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -32(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lbz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L362:
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -32(r2), r11
        l.j L361
        l.nop
L363:
L359:
L364:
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
        l.bf L366
        l.nop
        l.j L365
        l.nop
L366:
        l.lwz r11, -24(r2)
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
        l.bf L370
        l.nop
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
L370:
        l.sfeq r11, r0
        l.bf L368
        l.nop
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -8(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -28(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
L368:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -8(r2), r11
        l.j L364
        l.nop
L365:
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
        l.bf L373
        l.nop
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
L373:
        l.sfeq r11, r0
        l.bf L371
        l.nop
        l.lwz r11, -24(r2)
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
        l.bf L374
        l.nop
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_take
        l.nop
        l.addi r1, r1, 4
L374:
        l.movhi r11, hi(s_69)
        l.ori r11, r11, lo(s_69)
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
L371:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_lock
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -24(r2)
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
        l.lwz r11, -24(r2)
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
        l.lwz r11, -24(r2)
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
        l.lwz r11, -24(r2)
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
        l.lwz r11, -24(r2)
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
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.movhi r13, hi(g_OWNER)
        l.ori r13, r13, lo(g_OWNER)
        l.sw 0(r13), r11
        l.movhi r11, hi(s_70)
        l.ori r11, r11, lo(s_70)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -24(r2)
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
        l.movhi r11, hi(s_71)
        l.ori r11, r11, lo(s_71)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_72)
        l.ori r11, r11, lo(s_72)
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
f_drop:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -20
        l.lwz r11, 8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_find
        l.nop
        l.addi r1, r1, 4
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
        l.bf L376
        l.nop
        l.movhi r11, hi(s_73)
        l.ori r11, r11, lo(s_73)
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
L376:
        l.addi r11, r0, 0
        l.sw -8(r2), r11
        l.lwz r11, -4(r2)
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
        l.bf L378
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 16
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.sw -8(r2), r11
L378:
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
        l.bf L380
        l.nop
        l.movhi r11, hi(s_74)
        l.ori r11, r11, lo(s_74)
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
L380:
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_leave
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(b_CAB)
        l.ori r11, r11, lo(b_CAB)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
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
        l.sw -12(r2), r11
L382:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfne r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L383
        l.nop
        l.addi r11, r0, 0
        l.sw -16(r2), r11
        l.addi r11, r0, 5
        l.sw -20(r2), r11
L384:
        l.lwz r11, -16(r2)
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
        l.bf L386
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L385:
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -16(r2), r11
        l.j L384
        l.nop
L386:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 20
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L382
        l.nop
L383:
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.movhi r13, hi(g_COUNT)
        l.ori r13, r13, lo(g_COUNT)
        l.sw 0(r13), r11
        l.movhi r11, hi(s_75)
        l.ori r11, r11, lo(s_75)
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
f_trial:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -24
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L387
        l.nop
        l.movhi r11, hi(s_76)
        l.ori r11, r11, lo(s_76)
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
L387:
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 100
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -4(r2), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1000
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -8(r2), r11
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 64
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -12(r2), r11
        l.movhi r11, hi(s_77)
        l.ori r11, r11, lo(s_77)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_list
        l.nop
        l.movhi r11, hi(s_78)
        l.ori r11, r11, lo(s_78)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_79)
        l.ori r11, r11, lo(s_79)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 9
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_hand
        l.nop
        l.addi r1, r1, 8
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_whose
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_80)
        l.ori r11, r11, lo(s_80)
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
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_free
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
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
        l.bf L389
        l.nop
        l.movhi r11, hi(s_82)
        l.ori r11, r11, lo(s_82)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L390
        l.nop
L389:
        l.movhi r11, hi(s_83)
        l.ori r11, r11, lo(s_83)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
L390:
        l.movhi r11, hi(s_84)
        l.ori r11, r11, lo(s_84)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_end_call
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_85)
        l.ori r11, r11, lo(s_85)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_86)
        l.ori r11, r11, lo(s_86)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_find
        l.nop
        l.addi r1, r1, 4
        l.sw -16(r2), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.sw -20(r2), r11
        l.jal f_tm_largest
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_inside
        l.nop
        l.addi r1, r1, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 40
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -24(r2), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.jal f_tm_check
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_87)
        l.ori r11, r11, lo(s_87)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 23886
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 229
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sb 0(r12), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_leave
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 9
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_leave
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_88)
        l.ori r11, r11, lo(s_88)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_check
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_89)
        l.ori r11, r11, lo(s_89)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_list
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
f_circuits:
        l.addi r1, r1, -8
        l.ori r13, r9, 0
        l.sw 4(r1), r13
        l.sw 0(r1), r2
        l.ori r2, r1, 0
        l.addi r1, r1, -44
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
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
        l.bf L391
        l.nop
        l.movhi r11, hi(s_90)
        l.ori r11, r11, lo(s_90)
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
L391:
        l.movhi r11, hi(s_91)
        l.ori r11, r11, lo(s_91)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_new
        l.nop
        l.addi r1, r1, 8
        l.sw -4(r2), r11
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
        l.nop
        l.addi r1, r1, 8
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_list
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_92)
        l.ori r11, r11, lo(s_92)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_93)
        l.ori r11, r11, lo(s_93)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 12
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
        l.nop
        l.addi r1, r1, 8
        l.movhi r11, hi(s_94)
        l.ori r11, r11, lo(s_94)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_95)
        l.ori r11, r11, lo(s_95)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_new
        l.nop
        l.addi r1, r1, 8
        l.sw -8(r2), r11
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 10
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
        l.nop
        l.addi r1, r1, 8
        l.movhi r11, hi(s_96)
        l.ori r11, r11, lo(s_96)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -8(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_get
        l.nop
        l.addi r1, r1, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -12(r2), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -16(r2), r11
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -20(r2), r11
        l.addi r11, r0, 0
        l.sw -24(r2), r11
        l.addi r11, r0, 8
        l.sw -40(r2), r11
L393:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -40(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L395
        l.nop
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 5
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 255
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sub r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sw 0(r12), r11
L394:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -24(r2), r11
        l.j L393
        l.nop
L395:
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_new
        l.nop
        l.addi r1, r1, 8
        l.sw -28(r2), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 13
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
        l.nop
        l.addi r1, r1, 8
        l.addi r11, r0, 0
        l.sw -32(r2), r11
        l.addi r11, r0, 0
        l.sw -24(r2), r11
        l.addi r11, r0, 8
        l.sw -44(r2), r11
L396:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -44(r2)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sflts r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L398
        l.nop
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -12(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -16(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.mul r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.xor r11, r12, r11
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.sfeq r12, r11
        l.addi r11, r0, 1
        l.bf . + 12
        l.nop
        l.addi r11, r0, 0
        l.sfeq r11, r0
        l.bf L399
        l.nop
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -32(r2), r11
L399:
L397:
        l.lwz r11, -24(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -24(r2), r11
        l.j L396
        l.nop
L398:
        l.movhi r11, hi(s_97)
        l.ori r11, r11, lo(s_97)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -32(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_98)
        l.ori r11, r11, lo(s_98)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -20(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_99)
        l.ori r11, r11, lo(s_99)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -20(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 28
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_22)
        l.ori r11, r11, lo(s_22)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_100)
        l.ori r11, r11, lo(s_100)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 9
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_101)
        l.ori r11, r11, lo(s_101)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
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
        l.sfeq r11, r0
        l.bf L401
        l.nop
        l.movhi r11, hi(s_102)
        l.ori r11, r11, lo(s_102)
        l.j L402
        l.nop
L401:
        l.movhi r11, hi(s_103)
        l.ori r11, r11, lo(s_103)
L402:
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 6
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_set
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_104)
        l.ori r11, r11, lo(s_104)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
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
        l.sfeq r11, r0
        l.bf L403
        l.nop
        l.movhi r11, hi(s_102)
        l.ori r11, r11, lo(s_102)
        l.j L404
        l.nop
L403:
        l.movhi r11, hi(s_103)
        l.ori r11, r11, lo(s_103)
L404:
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 32
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 2
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 3
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_give
        l.nop
        l.addi r1, r1, 20
        l.sw -36(r2), r11
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.lwz r11, -36(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_put
        l.nop
        l.addi r1, r1, 12
        l.movhi r11, hi(s_105)
        l.ori r11, r11, lo(s_105)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.lwz r11, -28(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_vt_run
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
        l.sfeq r11, r0
        l.bf L405
        l.nop
        l.movhi r11, hi(s_102)
        l.ori r11, r11, lo(s_102)
        l.j L406
        l.nop
L405:
        l.movhi r11, hi(s_103)
        l.ori r11, r11, lo(s_103)
L406:
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 7
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_leave
        l.nop
        l.addi r1, r1, 4
        l.addi r11, r0, 8
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_leave
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_106)
        l.ori r11, r11, lo(s_106)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.jal f_tm_check
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_107)
        l.ori r11, r11, lo(s_107)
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
L407:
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
        l.bf L409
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
        l.movhi r11, hi(s_40)
        l.ori r11, r11, lo(s_40)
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
L408:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L407
        l.nop
L409:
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
        l.movhi r11, hi(s_108)
        l.ori r11, r11, lo(s_108)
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
L410:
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
        l.bf L412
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
        l.bf L415
        l.nop
        l.lwz r11, -8(r2)
        l.lwz r11, 0(r11)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_109)
        l.ori r11, r11, lo(s_109)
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
L415:
        l.sfeq r11, r0
        l.bf L413
        l.nop
        l.movhi r11, hi(s_40)
        l.ori r11, r11, lo(s_40)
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
        l.movhi r11, hi(s_110)
        l.ori r11, r11, lo(s_110)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_run
        l.nop
        l.addi r1, r1, 8
L413:
L411:
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L410
        l.nop
L412:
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
L416:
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
        l.bf L418
        l.nop
        l.j L416
        l.nop
L418:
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
        l.bf L420
        l.nop
        l.j L417
        l.nop
L420:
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
        l.bf L424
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
L424:
        l.sfeq r11, r0
        l.bf L422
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
        l.bf L425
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
L425:
        l.j L416
        l.nop
L422:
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
        l.bf L429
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
L429:
        l.sfeq r11, r0
        l.bf L427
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
L427:
        l.j L416
        l.nop
L417:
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
L430:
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
        l.bf L432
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
L432:
        l.sfeq r11, r0
        l.bf L431
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L430
        l.nop
L431:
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
        l.bf L433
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
L435:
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
        l.bf L436
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L435
        l.nop
L436:
L433:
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
        l.bf L437
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L437:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_111)
        l.ori r11, r11, lo(s_111)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L439
        l.nop
        l.movhi r11, hi(s_112)
        l.ori r11, r11, lo(s_112)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_113)
        l.ori r11, r11, lo(s_113)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_114)
        l.ori r11, r11, lo(s_114)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_115)
        l.ori r11, r11, lo(s_115)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_116)
        l.ori r11, r11, lo(s_116)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_117)
        l.ori r11, r11, lo(s_117)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_118)
        l.ori r11, r11, lo(s_118)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_119)
        l.ori r11, r11, lo(s_119)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_120)
        l.ori r11, r11, lo(s_120)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_121)
        l.ori r11, r11, lo(s_121)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_122)
        l.ori r11, r11, lo(s_122)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_123)
        l.ori r11, r11, lo(s_123)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_124)
        l.ori r11, r11, lo(s_124)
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
L439:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_125)
        l.ori r11, r11, lo(s_125)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L441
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
L441:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_126)
        l.ori r11, r11, lo(s_126)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L443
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
L443:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_127)
        l.ori r11, r11, lo(s_127)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L445
        l.nop
        l.addi r11, r0, 0
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L445:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_128)
        l.ori r11, r11, lo(s_128)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L447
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
L447:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_129)
        l.ori r11, r11, lo(s_129)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L449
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
L449:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_130)
        l.ori r11, r11, lo(s_130)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L451
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_drop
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
L451:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_131)
        l.ori r11, r11, lo(s_131)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L453
        l.nop
        l.jal f_tm_list
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L453:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_132)
        l.ori r11, r11, lo(s_132)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L455
        l.nop
        l.jal f_tm_check
        l.nop
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_107)
        l.ori r11, r11, lo(s_107)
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
L455:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_133)
        l.ori r11, r11, lo(s_133)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L457
        l.nop
        l.jal f_trial
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L457:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_134)
        l.ori r11, r11, lo(s_134)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L459
        l.nop
        l.jal f_circuits
        l.nop
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L459:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_135)
        l.ori r11, r11, lo(s_135)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfne r11, r0
        l.bf L463
        l.nop
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_136)
        l.ori r11, r11, lo(s_136)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
L463:
        l.sfeq r11, r0
        l.bf L461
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
        l.bf L464
        l.nop
        l.movhi r11, hi(s_73)
        l.ori r11, r11, lo(s_73)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L465
        l.nop
L464:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_136)
        l.ori r11, r11, lo(s_136)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L466
        l.nop
        l.movhi r11, hi(s_137)
        l.ori r11, r11, lo(s_137)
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
        l.movhi r11, hi(s_138)
        l.ori r11, r11, lo(s_138)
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
        l.movhi r11, hi(s_139)
        l.ori r11, r11, lo(s_139)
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
        l.j L467
        l.nop
L466:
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
        l.bf L468
        l.nop
        l.movhi r11, hi(s_140)
        l.ori r11, r11, lo(s_140)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.j L469
        l.nop
L468:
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
L469:
L467:
L465:
        l.addi r11, r0, 1
        l.ori r1, r2, 0
        l.lwz r2, 0(r1)
        l.lwz r13, 4(r1)
        l.ori r9, r13, 0
        l.addi r1, r1, 8
        l.jr r9
        l.nop
L461:
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.sw -8(r2), r11
        l.movhi r11, hi(b_LINE)
        l.ori r11, r11, lo(b_LINE)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_141)
        l.ori r11, r11, lo(s_141)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_same
        l.nop
        l.addi r1, r1, 8
        l.sfeq r11, r0
        l.bf L470
        l.nop
        l.lwz r11, -4(r2)
        l.sw -8(r2), r11
L472:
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
        l.bf L474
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
L474:
        l.sfeq r11, r0
        l.bf L473
        l.nop
        l.lwz r11, -4(r2)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 1
        l.lwz r12, 0(r1)
        l.addi r1, r1, 4
        l.add r11, r12, r11
        l.sw -4(r2), r11
        l.j L472
        l.nop
L473:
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
        l.bf L475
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
L475:
L470:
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
        l.bf L477
        l.nop
        l.movhi r11, hi(s_142)
        l.ori r11, r11, lo(s_142)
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
L477:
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
        l.movhi r11, hi(s_143)
        l.ori r11, r11, lo(s_143)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_144)
        l.ori r11, r11, lo(s_144)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_145)
        l.ori r11, r11, lo(s_145)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_146)
        l.ori r11, r11, lo(s_146)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_147)
        l.ori r11, r11, lo(s_147)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_144)
        l.ori r11, r11, lo(s_144)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_148)
        l.ori r11, r11, lo(s_148)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_149)
        l.ori r11, r11, lo(s_149)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.addi r11, r0, 0
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_put
        l.nop
        l.addi r1, r1, 20
        l.movhi r11, hi(s_150)
        l.ori r11, r11, lo(s_150)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_152)
        l.ori r11, r11, lo(s_152)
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
        l.movhi r11, hi(s_153)
        l.ori r11, r11, lo(s_153)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_154)
        l.ori r11, r11, lo(s_154)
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
        l.movhi r11, hi(s_155)
        l.ori r11, r11, lo(s_155)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_156)
        l.ori r11, r11, lo(s_156)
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
        l.movhi r11, hi(s_157)
        l.ori r11, r11, lo(s_157)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_158)
        l.ori r11, r11, lo(s_158)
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
        l.movhi r11, hi(s_159)
        l.ori r11, r11, lo(s_159)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_160)
        l.ori r11, r11, lo(s_160)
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
        l.movhi r11, hi(s_161)
        l.ori r11, r11, lo(s_161)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_162)
        l.ori r11, r11, lo(s_162)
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
        l.movhi r11, hi(s_163)
        l.ori r11, r11, lo(s_163)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_164)
        l.ori r11, r11, lo(s_164)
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
        l.movhi r11, hi(s_109)
        l.ori r11, r11, lo(s_109)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_151)
        l.ori r11, r11, lo(s_151)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, hi(s_165)
        l.ori r11, r11, lo(s_165)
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
        l.movhi r11, hi(b_SLOTS)
        l.ori r11, r11, lo(b_SLOTS)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.movhi r11, 0x4
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_tm_start
        l.nop
        l.addi r1, r1, 8
        l.movhi r11, hi(s_166)
        l.ori r11, r11, lo(s_166)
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
        l.movhi r11, hi(s_167)
        l.ori r11, r11, lo(s_167)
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
        l.movhi r11, hi(s_168)
        l.ori r11, r11, lo(s_168)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_169)
        l.ori r11, r11, lo(s_169)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_puts
        l.nop
        l.addi r1, r1, 4
        l.movhi r13, hi(g_TM_BYTES)
        l.ori r13, r13, lo(g_TM_BYTES)
        l.lwz r11, 0(r13)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_putn
        l.nop
        l.addi r1, r1, 4
        l.movhi r11, hi(s_170)
        l.ori r11, r11, lo(s_170)
        l.addi r1, r1, -4
        l.sw 0(r1), r11
        l.jal f_say
        l.nop
        l.addi r1, r1, 4
        l.jal f_selftest
        l.nop
L479:
        l.movhi r11, hi(s_171)
        l.ori r11, r11, lo(s_171)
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
        l.bf L481
        l.nop
        l.j L480
        l.nop
L481:
        l.j L479
        l.nop
L480:
        l.movhi r11, hi(s_172)
        l.ori r11, r11, lo(s_172)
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
