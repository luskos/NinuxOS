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
f_puts:
        addi.d $sp, $sp, -16
        move $t0, $ra
        st.d $t0, $sp, 8
        st.d $fp, $sp, 0
        move $fp, $sp
L141:
        ld.d $a0, $fp, 16
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L142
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
        b L141
L142:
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
        beqz $a0, L143
        addi.d $a0, $zero, 45
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 16
        sub.d $a0, $zero, $a0
        st.d $a0, $fp, 16
L143:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L145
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
L145:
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
L147:
        ld.d $a0, $fp, 24
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L149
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
L149:
        beqz $a0, L148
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
        b L147
L148:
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
L150:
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
        beqz $a0, L151
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L150
L151:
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
L152:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L154
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
L153:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L152
L154:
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
        beqz $a0, L155
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L155:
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
L157:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L159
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
        beqz $a0, L160
        ld.d $a0, $fp, -16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L160:
L158:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L157
L159:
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
        beqz $a0, L162
        ld.d $a0, $fp, 24
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_24
        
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
L162:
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
        la.pcrel $a0, s_25
        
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
        la.pcrel $a0, s_26
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 100
        st.d $a0, $fp, -32
L164:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L166
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -24
L167:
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
        beqz $a0, L168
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
        beqz $a0, L169
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        b L168
L169:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L167
L168:
        ld.d $a0, $fp, -24
        beqz $a0, L171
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
L171:
L165:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L164
L166:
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
        la.pcrel $a0, s_27
        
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
L173:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L175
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
L174:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L173
L175:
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
L176:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L178
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L177:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L176
L178:
        la.pcrel $a0, s_28
        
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
        beqz $a0, L179
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L179:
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
        la.pcrel $a0, s_29
        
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
        la.pcrel $a0, s_30
        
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
        beqz $a0, L181
        la.pcrel $a0, s_31
        
        st.d $a0, $fp, 16
L181:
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
        beqz $a0, L183
        addi.d $a0, $zero, 31
        st.d $a0, $fp, -8
L183:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -40
L185:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L187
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
L186:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L185
L187:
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
L188:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L190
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
L191:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L193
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
        beqz $a0, L194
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
L194:
L192:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L191
L193:
L189:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L188
L190:
        la.pcrel $a0, s_32
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_33
        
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
        la.pcrel $a0, s_34
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_35
        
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
        la.pcrel $a0, s_36
        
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
        la.pcrel $a0, s_37
        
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
        la.pcrel $a0, s_38
        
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
        la.pcrel $a0, s_39
        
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
        la.pcrel $a0, s_40
        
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
        la.pcrel $a0, s_41
        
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
        beqz $a0, L196
        la.pcrel $a0, s_42
        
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
L196:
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
        beqz $a0, L198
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
        beqz $a0, L200
        la.pcrel $t0, g_OWNER
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_may
        addi.d $sp, $sp, 8
        st.d $a0, $fp, -16
L200:
L198:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 64
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L202
        la.pcrel $a0, s_43
        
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
L202:
        la.pcrel $a0, s_44
        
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
        la.pcrel $a0, s_45
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_46
        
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
L204:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L205
        bl f___getc
        st.d $a0, $fp, -24
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L206
        b L204
L206:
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
        beqz $a0, L210
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 57
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L210:
        beqz $a0, L208
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L209
L208:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 97
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L213
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 102
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L213:
        beqz $a0, L211
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 87
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L212
L211:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 65
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L216
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 70
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        xori $a0, $a0, 1
L216:
        beqz $a0, L214
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 55
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        sub.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L215
L214:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 46
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L217
        addi.d $a0, $zero, -1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L217:
L215:
L212:
L209:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L219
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
L219:
        b L204
L205:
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
        beqz $a0, L221
        bl f_room
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L221:
        addi.d $a0, $zero, 72
        st.d $a0, $fp, -8
        la.pcrel $a0, s_47
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
L223:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L224
        bl f_hexin
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L225
        la.pcrel $a0, s_48
        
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
L225:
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
        b L223
L224:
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
        beqz $a0, L227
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
        beqz $a0, L227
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
        beqz $a0, L227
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
L227:
        st.d $a0, $fp, -40
        ld.d $a0, $fp, -40
        beqz $a0, L228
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
        beqz $a0, L228
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L228
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L228
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L228:
        st.d $a0, $fp, -40
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -48
        ld.d $a0, $fp, -40
        beqz $a0, L229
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
L229:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L231
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -64
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -72
L233:
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -72
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L235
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
L234:
        ld.d $a0, $fp, -64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -64
        b L233
L235:
L231:
L236:
        bl f_hexin
        st.d $a0, $fp, -56
        ld.d $a0, $fp, -56
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L238
        b L237
L238:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L242
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L242:
        beqz $a0, L240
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
L240:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L236
L237:
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L245
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L245:
        beqz $a0, L243
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L246
        ld.d $a0, $fp, -48
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_tm_take
        addi.d $sp, $sp, 8
L246:
        la.pcrel $a0, s_49
        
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
L243:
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
        la.pcrel $a0, s_50
        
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
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_52
        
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
        beqz $a0, L248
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
L248:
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
        beqz $a0, L250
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
L250:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 2
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L252
        la.pcrel $a0, s_54
        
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
L252:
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
L254:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L255
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -32
        addi.d $a0, $zero, 5
        st.d $a0, $fp, -40
L256:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L258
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
L257:
        ld.d $a0, $fp, -32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -32
        b L256
L258:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L254
L255:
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
        la.pcrel $a0, s_55
        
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
        beqz $a0, L259
        la.pcrel $a0, s_56
        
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
L259:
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
        la.pcrel $a0, s_57
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_tm_list
        la.pcrel $a0, s_58
        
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
        la.pcrel $a0, s_59
        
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
        la.pcrel $a0, s_60
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_61
        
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
        beqz $a0, L261
        la.pcrel $a0, s_62
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L262
L261:
        la.pcrel $a0, s_63
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
L262:
        la.pcrel $a0, s_64
        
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
        la.pcrel $a0, s_65
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_66
        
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
        la.pcrel $a0, s_67
        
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
        la.pcrel $a0, s_68
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_69
        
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
L263:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L265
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
        la.pcrel $a0, s_70
        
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
L264:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L263
L265:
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
        la.pcrel $a0, s_71
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L266:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L268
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
        beqz $a0, L271
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_72
        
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
L271:
        beqz $a0, L269
        la.pcrel $a0, s_70
        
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
        la.pcrel $a0, s_73
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_run
        addi.d $sp, $sp, 16
L269:
L267:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L266
L268:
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
L272:
        bl f___getc
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L274
        b L272
L274:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 13
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L276
        b L273
L276:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L280
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 127
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L280:
        beqz $a0, L278
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        beqz $a0, L281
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
L281:
        b L272
L278:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L285
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 78
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L285:
        beqz $a0, L283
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
L283:
        b L272
L273:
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
L286:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L288
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L288:
        beqz $a0, L287
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L286
L287:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L289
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
L291:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L292
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L291
L292:
L289:
        la.pcrel $a0, b_LINE
        
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L293
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L293:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_74
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L295
        la.pcrel $a0, s_75
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_76
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_77
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_78
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_79
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_80
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_81
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_82
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_83
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_84
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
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
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L295:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_87
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L297
        bl f_listing
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L297:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_88
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L299
        bl f_selftest
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L299:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_89
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L301
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L301:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_90
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L303
        bl f_room
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L303:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_91
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L305
        bl f_load
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L305:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_92
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L307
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
L307:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_93
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L309
        bl f_tm_list
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L309:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_94
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L311
        bl f_tm_check
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_95
        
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
L311:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_96
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L313
        bl f_trial
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L313:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_97
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        bnez $a0, L317
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_98
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
L317:
        beqz $a0, L315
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
        beqz $a0, L318
        la.pcrel $a0, s_53
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L319
L318:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_98
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L320
        la.pcrel $a0, s_99
        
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
        la.pcrel $a0, s_100
        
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
        la.pcrel $a0, s_101
        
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
        b L321
L320:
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
        beqz $a0, L322
        la.pcrel $a0, s_102
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L323
L322:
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
L323:
L321:
L319:
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L315:
        la.pcrel $a0, b_LINE
        
        st.d $a0, $fp, -16
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_103
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L324
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -16
L326:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L328
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L328:
        beqz $a0, L327
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L326
L327:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L329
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
L329:
L324:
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
        beqz $a0, L331
        la.pcrel $a0, s_104
        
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
L331:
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
        la.pcrel $a0, s_105
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_106
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_107
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_108
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_109
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_106
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_110
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_111
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_112
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_114
        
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
        la.pcrel $a0, s_115
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_116
        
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
        la.pcrel $a0, s_117
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_118
        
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
        la.pcrel $a0, s_119
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_120
        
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
        la.pcrel $a0, s_121
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_122
        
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
        la.pcrel $a0, s_123
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_124
        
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
        la.pcrel $a0, s_125
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_126
        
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
        la.pcrel $a0, s_72
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_113
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_127
        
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
        la.pcrel $a0, s_128
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_0
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_129
        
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
        la.pcrel $a0, s_130
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_131
        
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
        la.pcrel $a0, s_132
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_selftest
L333:
        la.pcrel $a0, s_133
        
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
        beqz $a0, L335
        b L334
L335:
        b L333
L334:
        la.pcrel $a0, s_134
        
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
b_CAB: .skip 640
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
