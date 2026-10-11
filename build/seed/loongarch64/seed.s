# Seed.asmo for LoongArch64
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        la.pcrel $sp, boot_stack_top
        
        bl f___start
halted:
        idle 0
        b halted
f___start:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $a0, $zero, 2
        la.pcrel $t0, g_OWNER
        
        st.d $a0, $t0, 0
        bl f_main
        b halted
f___putc:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
L1:
        lu12i.w $a0, 0x1fe00
        ori $a0, $a0, 0x1e5
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L2
        b L1
L2:
        lu12i.w $a0, 0x1fe00
        ori $a0, $a0, 0x1e0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f___getc:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        lu12i.w $a0, 0x1fe00
        ori $a0, $a0, 0x1e5
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L3
        addi.d $a0, $zero, -1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L3:
        lu12i.w $a0, 0x1fe00
        ori $a0, $a0, 0x1e0
        ld.bu $a0, $a0, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_puts:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
L5:
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L6
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, 16
        b L5
L6:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_putn:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L7
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        div.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
L7:
        addi.d $a0, $zero, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mod.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_nl:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $a0, $zero, 13
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_head:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $a0, $zero, 48
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_seal:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xb4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_write:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xb4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xd4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 48
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_fill:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 24
        st.d $a0, $fp, -16
L9:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L11
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
L10:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L9
L11:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_start:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 15
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        la.pcrel $t0, g_TM_FROM
        
        st.d $a0, $t0, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        la.pcrel $t0, g_TM_BYTES
        
        st.d $a0, $t0, 0
        addi.d $a0, $zero, 0
        la.pcrel $t0, g_TM_FAULTS
        
        st.d $a0, $t0, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 256
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L12
        addi.d $a0, $zero, 0
        la.pcrel $t0, g_TM_BYTES
        
        st.d $a0, $t0, 0
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L12:
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 229
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_fill
        addi.d $sp, $sp, 24
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_write
        addi.d $sp, $sp, 40
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_inside:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_holds:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_sound:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xb4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L16
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L16:
        beqz $a0, L14
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L14:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L19
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
L19:
        beqz $a0, L17
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L17:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L20
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xd4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L20:
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_next:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_sound
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L23
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L23:
        beqz $a0, L21
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L21:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, 16
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L24
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L24:
        ld.d $a0, $fp, 16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_find:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L26
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L26:
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -8
L28:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L29
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L32
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L32:
        beqz $a0, L30
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L30:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        b L28
L29:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_free:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -16
L33:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L35
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L35:
        beqz $a0, L34
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L36
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L36:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        b L33
L34:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_largest:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -16
L38:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L40
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L40:
        beqz $a0, L39
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L43
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L44
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
L44:
L43:
        beqz $a0, L41
        ld.d $a0, $fp, -16
        st.d $a0, $fp, -8
L41:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        b L38
L39:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_may:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        bl f_tm_free
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L45
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L45:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L47
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L47:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        div.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_give:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -64
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L51
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L51
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L51
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_may
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
L51:
        beqz $a0, L49
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L49:
        bl f_tm_head
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 15
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -16
L52:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L53
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L56
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L56
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L57
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L57:
L56:
        beqz $a0, L54
        b L53
L54:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        b L52
L53:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L58
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L58:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L60
        ld.d $a0, $fp, -24
        st.d $a0, $fp, -8
L60:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -40
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -48
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -40
        st.d $a0, $fp, -64
L62:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L64
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 229
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L65
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -48
L65:
L63:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -56
        b L62
L64:
        ld.d $a0, $fp, -48
        beqz $a0, L67
        la.pcrel $t0, g_TM_FAULTS
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        la.pcrel $t0, g_TM_FAULTS
        
        st.d $a0, $t0, 0
        la.pcrel $a0, s_1
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
L67:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L69
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_write
        addi.d $sp, $sp, 40
L69:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_write
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_head
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_fill
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -32
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_take:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -40
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L73
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L73
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L73:
        beqz $a0, L71
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L71:
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L76
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L76
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_sound
        addi.d $sp, $sp, 8
L76:
        beqz $a0, L74
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
L74:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L79
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xd4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L79:
        beqz $a0, L77
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L82
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_sound
        addi.d $sp, $sp, 8
        beqz $a0, L82
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L82:
        beqz $a0, L80
        ld.d $a0, $fp, -40
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
L80:
L77:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 229
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_fill
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_write
        addi.d $sp, $sp, 40
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_hand:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L85
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L85
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L85
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L85:
        beqz $a0, L83
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L83:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_lock:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L88
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L88
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L88:
        beqz $a0, L86
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L86:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_whose:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L89
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L89:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_off:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -16
L91:
        ld.d $a0, $fp, -16
        beqz $a0, L93
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L93:
        beqz $a0, L92
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L94:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L95
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L98
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L99
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L99:
L98:
        beqz $a0, L96
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_take
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -16
        b L95
L96:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -24
        b L94
L95:
        b L91
L92:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_leave:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L100
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L100:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_off
        addi.d $sp, $sp, 16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_end_call:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L102
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L102:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_off
        addi.d $sp, $sp, 16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_list:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L104
        la.pcrel $a0, s_2
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L104:
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -8
L106:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L107
        la.pcrel $a0, s_3
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_4
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_5
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L108
        la.pcrel $a0, s_6
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        b L109
L108:
        la.pcrel $a0, s_7
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L110
        la.pcrel $a0, s_8
        
        b L111
L110:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L112
        la.pcrel $a0, s_9
        
        b L113
L112:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L114
        la.pcrel $a0, s_10
        
        b L115
L114:
        la.pcrel $a0, s_11
        
L115:
L113:
L111:
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L116
        la.pcrel $a0, s_12
        
        b L117
L116:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L118
        la.pcrel $a0, s_13
        
        b L119
L118:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L120
        la.pcrel $a0, s_14
        
        b L121
L120:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L122
        la.pcrel $a0, s_15
        
        b L123
L122:
        la.pcrel $a0, s_16
        
L123:
L121:
L119:
L117:
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
L109:
        bl f_tm_nl
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        b L106
L107:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_tm_check:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -64
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L124:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L126
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L126:
        beqz $a0, L125
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_sound
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L127
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        la.pcrel $a0, s_17
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xb4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L131
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_seal
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L131:
        beqz $a0, L129
        la.pcrel $a0, s_18
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L129:
        la.pcrel $a0, s_19
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_20
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
        b L128
L127:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L132
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -48
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -48
        st.d $a0, $fp, -64
L134:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L136
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 229
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L137
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        la.pcrel $a0, s_21
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_FROM
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
        b L136
L137:
L135:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -56
        b L134
L136:
L132:
L128:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_next
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -24
        b L124
L125:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L139
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        la.pcrel $a0, s_23
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        bl f_tm_nl
L139:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_at:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_new:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L141
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L141:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x7
        ori $a0, $a0, 0xb56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_set:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, 40
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_put:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_get:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_row:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L145
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L145:
        beqz $a0, L143
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L143:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L148
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L148:
        beqz $a0, L146
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L146:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        div.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_check:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -80
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L151
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L151
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        bnez $a0, L151
        ld.d $a0, $fp, 16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x7
        ori $a0, $a0, 0xb56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L151:
        beqz $a0, L149
        addi.d $a0, $zero, -1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L149:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L154
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
L154:
        beqz $a0, L152
        addi.d $a0, $zero, -1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L152:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -24
        st.d $a0, $fp, -80
L155:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -80
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L157
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -48
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -64
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L160
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 15
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
L160:
        beqz $a0, L158
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L158:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L161
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L165
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        bnez $a0, L165
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        bnez $a0, L165
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
L165:
        beqz $a0, L163
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L163:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L168
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        bnez $a0, L169
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
L169:
L168:
        beqz $a0, L166
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L166:
L161:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 11
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L170
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_row
        addi.d $sp, $sp, 24
        st.d $a0, $fp, -72
        ld.d $a0, $fp, -72
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L174
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_row
        addi.d $sp, $sp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L174:
        beqz $a0, L172
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L172:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 14
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L177
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_row
        addi.d $sp, $sp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L177:
        beqz $a0, L175
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L175:
L170:
L156:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L155
L157:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_work:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -80
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L178
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L178:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L180
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L180:
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -24
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 11
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L182
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -48
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -56
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_row
        addi.d $sp, $sp, 24
        st.d $a0, $fp, -80
L184:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -80
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L186
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -64
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 14
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L187
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, -1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        st.d $a0, $fp, -64
        b L188
L187:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -72
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 11
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L189
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        st.d $a0, $fp, -64
        b L190
L189:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 12
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L191
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        or $a0, $a1, $a0
        st.d $a0, $fp, -64
        b L192
L191:
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        st.d $a0, $fp, -64
L192:
L190:
L188:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L185:
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -56
        b L184
L186:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L182:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L193
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        and $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L194
L193:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L195
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        or $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L196
L195:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L197
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L198
L197:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L199
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, -1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L200
L199:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L201
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L202
L201:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 7
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L203
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -40
        b L204
L203:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L205
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L207
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -40
L207:
        b L206
L205:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L209
        ld.d $a0, $fp, -32
        st.d $a0, $fp, -40
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_run:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -72
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_check
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L211
        la.pcrel $t0, g_VT_REFUSED
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        la.pcrel $t0, g_VT_REFUSED
        
        st.d $a0, $t0, 0
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L211:
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        ld.d $a0, $fp, 16
        st.d $a0, $fp, -48
L213:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L215
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -16
        st.d $a0, $fp, -56
L216:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L218
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_work
        addi.d $sp, $sp, 24
L217:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L216
L218:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -16
        st.d $a0, $fp, -64
L219:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L221
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L222
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L222:
L220:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L219
L221:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -16
        st.d $a0, $fp, -72
L224:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L226
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L227
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L227:
L225:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L224
L226:
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L214:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L213
L215:
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_name:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L229
        la.pcrel $a0, s_24
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L229:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L231
        la.pcrel $a0, s_25
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L231:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L233
        la.pcrel $a0, s_26
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L233:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L235
        la.pcrel $a0, s_27
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L235:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L237
        la.pcrel $a0, s_28
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L237:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L239
        la.pcrel $a0, s_29
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L239:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L241
        la.pcrel $a0, s_30
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L241:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 7
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L243
        la.pcrel $a0, s_31
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L243:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L245
        la.pcrel $a0, s_32
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L245:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 9
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L247
        la.pcrel $a0, s_33
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L247:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L249
        la.pcrel $a0, s_34
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L249:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 11
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L251
        la.pcrel $a0, s_35
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L251:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 12
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L253
        la.pcrel $a0, s_36
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L253:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 13
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L255
        la.pcrel $a0, s_37
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L255:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 14
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L257
        la.pcrel $a0, s_38
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L257:
        la.pcrel $a0, s_39
        
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_vt_list:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -40
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -40
L259:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L261
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_at
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -32
        la.pcrel $a0, s_40
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_4
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_name
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L262
        la.pcrel $a0, s_41
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L266
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L266
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 14
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L266:
        beqz $a0, L264
        la.pcrel $a0, s_42
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
L264:
L262:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 11
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L267
        la.pcrel $a0, s_43
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_putn
        addi.d $sp, $sp, 8
L267:
        bl f_tm_nl
L260:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L259
L261:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_puts:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
L269:
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L270
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, 16
        b L269
L270:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_nl:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $a0, $zero, 13
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_say:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        bl f_nl
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_putn:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L271
        addi.d $a0, $zero, 45
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 16
        sub.d $a0, $zero, $a0
        st.d $a0, $fp, 16
L271:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L273
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        div.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
L273:
        addi.d $a0, $zero, 48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mod.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_same:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
L275:
        ld.d $a0, $fp, 24
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L277
        ld.d $a0, $fp, 24
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L277:
        beqz $a0, L276
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, 24
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, 16
        b L275
L276:
        ld.d $a0, $fp, 24
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_length:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
L278:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L279
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L278
L279:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_pad:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_length
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, 16
        st.d $a0, $fp, -16
L280:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L282
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
L281:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L280
L282:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_put:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L283
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L283:
        la.pcrel $a0, b_CAB
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        la.pcrel $t0, g_COUNT
        
        st.d $a0, $t0, 0
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_find:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L285:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L287
        la.pcrel $a0, b_CAB
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L288
        ld.d $a0, $fp, -16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L288:
L286:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L285
L287:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_run:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -8
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L290
        ld.d $a0, $fp, 24
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_44
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L290:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        jirl $ra, $a0, 0
        addi.d $sp, $sp, 8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_hello:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        la.pcrel $a0, s_45
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_0
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_primes:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -32
        la.pcrel $a0, s_46
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 100
        st.d $a0, $fp, -32
L292:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L294
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -24
L295:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
        beqz $a0, L296
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mod.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L297
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        b L296
L297:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L295
L296:
        ld.d $a0, $fp, -24
        beqz $a0, L299
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
L299:
L293:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L292
L294:
        bl f_nl
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_fib:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -40
        la.pcrel $a0, s_47
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        addi.d $a0, $zero, 23
        st.d $a0, $fp, -40
L301:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L303
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -16
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -32
        st.d $a0, $fp, -16
L302:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L301
L303:
        bl f_nl
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_total:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 101
        st.d $a0, $fp, -24
L304:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L306
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L305:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L304
L306:
        la.pcrel $a0, s_48
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        bl f_nl
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_move:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L307
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L307:
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_move
        addi.d $sp, $sp, 32
        la.pcrel $t0, g_MOVES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        la.pcrel $t0, g_MOVES
        
        st.d $a0, $t0, 0
        ld.d $a0, $fp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_move
        addi.d $sp, $sp, 32
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_hanoi:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $a0, $zero, 0
        la.pcrel $t0, g_MOVES
        
        st.d $a0, $t0, 0
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_move
        addi.d $sp, $sp, 32
        la.pcrel $a0, s_49
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $t0, g_MOVES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_50
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_sort:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -56
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L309
        la.pcrel $a0, s_51
        
        st.d $a0, $fp, 16
L309:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_length
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 31
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        beqz $a0, L311
        addi.d $a0, $zero, 31
        st.d $a0, $fp, -8
L311:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -40
L313:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L315
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
L314:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L313
L315:
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -48
L316:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L318
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -56
L319:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L321
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        beqz $a0, L322
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        st.d $a0, $fp, -32
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
L322:
L320:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L319
L321:
L317:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L316
L318:
        la.pcrel $a0, s_52
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_53
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_bits:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -32
        addi.d $a0, $zero, 7
        st.d $a0, $fp, -8
        addi.d $a0, $zero, -6
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 12
        st.d $a0, $fp, -24
        lu12i.w $a0, 0x7
        ori $a0, $a0, 0x530
        st.d $a0, $fp, -32
        la.pcrel $a0, s_54
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_55
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_56
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sll.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_57
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 9
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sra.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_58
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        div.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_59
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mod.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_60
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_61
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        nor $a0, $a0, $zero
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_echo:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_room:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L324
        la.pcrel $a0, s_62
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L324:
        bl f_tm_largest
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L326
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_holds
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
        la.pcrel $t0, g_OWNER
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_may
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L328
        la.pcrel $t0, g_OWNER
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_may
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
L328:
L326:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L330
        la.pcrel $a0, s_63
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L330:
        la.pcrel $a0, s_64
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_65
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_66
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_hexin:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -32
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
L332:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L333
        bl f___getc
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L334
        b L332
L334:
        addi.d $a0, $zero, -1
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L338
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 57
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L338:
        beqz $a0, L336
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L337
L336:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 97
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L341
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 102
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L341:
        beqz $a0, L339
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 87
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L340
L339:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 65
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L344
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 70
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L344:
        beqz $a0, L342
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 55
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L343
L342:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 46
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L345
        addi.d $a0, $zero, -1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L345:
L343:
L340:
L337:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L347
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
L347:
        b L332
L333:
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_load:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -72
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L349
        bl f_room
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L349:
        addi.d $a0, $zero, 72
        st.d $a0, $fp, -8
        la.pcrel $a0, s_67
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
L351:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L352
        bl f_hexin
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L353
        la.pcrel $a0, s_68
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L353:
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L351
L352:
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -24
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        st.d $a0, $fp, -32
        la.pcrel $a0, b_HEADBUF
        
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 79
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L355
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 77
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L355
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 83
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L355
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 65
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L355:
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        beqz $a0, L356
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L356
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L356
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L356
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L356:
        st.d $a0, $fp, -40
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -48
        ld.d $a0, $fp, -40
        beqz $a0, L357
        la.pcrel $t0, g_OWNER
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -48
L357:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L359
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -64
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -72
L361:
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L363
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, b_HEADBUF
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.bu $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
L362:
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -64
        b L361
L363:
L359:
L364:
        bl f_hexin
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L366
        b L365
L366:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L370
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L370:
        beqz $a0, L368
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
L368:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L364
L365:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L373
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L373:
        beqz $a0, L371
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L374
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_take
        addi.d $sp, $sp, 8
L374:
        la.pcrel $a0, s_69
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L371:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_lock
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $t0, g_OWNER
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        la.pcrel $t0, g_OWNER
        
        st.d $a0, $t0, 0
        la.pcrel $a0, s_70
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_71
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_72
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_drop:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -40
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L376
        la.pcrel $a0, s_73
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L376:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L378
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
L378:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L380
        la.pcrel $a0, s_74
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L380:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_leave
        addi.d $sp, $sp, 8
        la.pcrel $a0, b_CAB
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
L382:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L383
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        addi.d $a0, $zero, 5
        st.d $a0, $fp, -40
L384:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L386
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L385:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L384
L386:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L382
L383:
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        la.pcrel $t0, g_COUNT
        
        st.d $a0, $t0, 0
        la.pcrel $a0, s_75
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_trial:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -48
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L387
        la.pcrel $a0, s_76
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L387:
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 100
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1000
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -24
        la.pcrel $a0, s_77
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_tm_list
        la.pcrel $a0, s_78
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_79
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 9
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_hand
        addi.d $sp, $sp, 16
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_whose
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_80
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_81
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_free
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L389
        la.pcrel $a0, s_82
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L390
L389:
        la.pcrel $a0, s_83
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
L390:
        la.pcrel $a0, s_84
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_end_call
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_85
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_86
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -32
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -40
        bl f_tm_largest
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_inside
        addi.d $sp, $sp, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -48
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_87
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x5
        ori $a0, $a0, 0xd4e
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 229
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_leave
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 9
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_leave
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_88
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_89
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_tm_list
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_circuits:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -88
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L391
        la.pcrel $a0, s_90
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L391:
        la.pcrel $a0, s_91
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_new
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_list
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_92
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_93
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 12
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        la.pcrel $a0, s_94
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_95
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_new
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        la.pcrel $a0, s_96
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_get
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -24
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -32
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -40
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -48
        addi.d $a0, $zero, 8
        st.d $a0, $fp, -80
L393:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -80
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L395
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 255
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.d $a0, $a1, 0
L394:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -48
        b L393
L395:
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_new
        addi.d $sp, $sp, 16
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 13
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -64
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -48
        addi.d $a0, $zero, 8
        st.d $a0, $fp, -88
L396:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -88
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L398
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L399
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -64
L399:
L397:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -48
        b L396
L398:
        la.pcrel $a0, s_97
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_98
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -40
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_99
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_100
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 9
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_101
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L401
        la.pcrel $a0, s_102
        
        b L402
L401:
        la.pcrel $a0, s_103
        
L402:
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 4
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_set
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_104
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L403
        la.pcrel $a0, s_102
        
        b L404
L403:
        la.pcrel $a0, s_103
        
L404:
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 3
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_give
        addi.d $sp, $sp, 40
        st.d $a0, $fp, -72
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_put
        addi.d $sp, $sp, 24
        la.pcrel $a0, s_105
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_vt_run
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L405
        la.pcrel $a0, s_102
        
        b L406
L405:
        la.pcrel $a0, s_103
        
L406:
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 7
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_leave
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_leave
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_106
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_107
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_listing:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L407:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L409
        la.pcrel $a0, b_CAB
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        la.pcrel $a0, s_40
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_pad
        addi.d $sp, $sp, 16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 6
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_pad
        addi.d $sp, $sp, 16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
L408:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L407
L409:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_selftest:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        la.pcrel $a0, s_108
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L410:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L412
        la.pcrel $a0, b_CAB
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 5
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        mul.d $a0, $a1, $a0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L415
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_109
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L415:
        beqz $a0, L413
        la.pcrel $a0, s_40
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_pad
        addi.d $sp, $sp, 16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_110
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_run
        addi.d $sp, $sp, 16
L413:
L411:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L410
L412:
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_readline:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -16
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
L416:
        bl f___getc
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L418
        b L416
L418:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 13
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L420
        b L417
L420:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L424
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 127
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L424:
        beqz $a0, L422
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        beqz $a0, L425
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
L425:
        b L416
L422:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L429
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 78
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L429:
        beqz $a0, L427
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
L427:
        b L416
L417:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        bl f_nl
        ld.d $a0, $fp, -8
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_command:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        addi.d $sp, $sp, -24
        la.pcrel $a0, b_LINE
        
        st.d $a0, $fp, -8
L430:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L432
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L432:
        beqz $a0, L431
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L430
L431:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L433
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L435:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L436
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L435
L436:
L433:
        la.pcrel $a0, b_LINE
        
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L437
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L437:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_111
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L439
        la.pcrel $a0, s_112
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_114
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_115
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_116
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_117
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_118
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_119
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_120
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_121
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_122
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_123
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_124
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L439:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_125
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L441
        bl f_listing
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L441:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_126
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L443
        bl f_selftest
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L443:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_127
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L445
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L445:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_128
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L447
        bl f_room
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L447:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_129
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L449
        bl f_load
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L449:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_130
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L451
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_drop
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L451:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_131
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L453
        bl f_tm_list
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L453:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_132
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L455
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_107
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L455:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_133
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L457
        bl f_trial
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L457:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_134
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L459
        bl f_circuits
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L459:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_135
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        bnez $a0, L463
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_136
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
L463:
        beqz $a0, L461
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L464
        la.pcrel $a0, s_73
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L465
L464:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_136
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L466
        la.pcrel $a0, s_137
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_138
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_139
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L467
L466:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L468
        la.pcrel $a0, s_140
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L469
L468:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
L469:
L467:
L465:
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L461:
        la.pcrel $a0, b_LINE
        
        st.d $a0, $fp, -16
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_141
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L470
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -16
L472:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L474
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L474:
        beqz $a0, L473
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L472
L473:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L475
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        st.b $a0, $a1, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L475:
L470:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_find
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L477
        la.pcrel $a0, s_142
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L477:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_run
        addi.d $sp, $sp, 16
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
f_main:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
        la.pcrel $a0, s_143
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_144
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_145
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_146
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_147
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_144
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_148
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_149
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_150
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_152
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_hello
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_153
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_154
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_primes
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_155
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_156
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_fib
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_157
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_158
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_total
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_159
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_160
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_hanoi
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_161
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_162
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_sort
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_163
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_164
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_bits
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_109
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_151
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_165
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, f_echo
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        bl f_nl
        la.pcrel $a0, b_SLOTS
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        lu12i.w $a0, 0x40
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_start
        addi.d $sp, $sp, 16
        la.pcrel $a0, s_166
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_0
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_167
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_168
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_169
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $t0, g_TM_BYTES
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_170
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_selftest
L479:
        la.pcrel $a0, s_171
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        bl f_readline
        bl f_command
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L481
        b L480
L481:
        b L479
L480:
        la.pcrel $a0, s_172
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b halted
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
        .balign 8
s_0:
        .ascii "LoongArch64"; .byte 0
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
b_CAB: .skip 640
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
