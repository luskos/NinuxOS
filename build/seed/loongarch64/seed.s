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
f_puts:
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
        beqz $a0, L7
        addi.d $a0, $zero, 45
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
        ld.d $a0, $fp, 16
        sub.d $a0, $zero, $a0
        st.d $a0, $fp, 16
L7:
        ld.d $a0, $fp, 16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 10
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L9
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
L9:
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
L11:
        ld.d $a0, $fp, 24
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L13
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
L13:
        beqz $a0, L12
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
        b L11
L12:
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
L14:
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
        beqz $a0, L15
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L14
L15:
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
L16:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L18
        addi.d $a0, $zero, 32
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f___putc
        addi.d $sp, $sp, 8
L17:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L16
L18:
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
        beqz $a0, L19
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L19:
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
L21:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L23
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
        beqz $a0, L24
        ld.d $a0, $fp, -16
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L24:
L22:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L21
L23:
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
        beqz $a0, L26
        ld.d $a0, $fp, 24
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_1
        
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
L26:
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
        la.pcrel $a0, s_2
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_0
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_3
        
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
        la.pcrel $a0, s_4
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -8
        addi.d $a0, $zero, 100
        st.d $a0, $fp, -32
L28:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L30
        addi.d $a0, $zero, 2
        st.d $a0, $fp, -16
        addi.d $a0, $zero, 1
        st.d $a0, $fp, -24
L31:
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
        beqz $a0, L32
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
        beqz $a0, L33
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -24
        b L32
L33:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L31
L32:
        ld.d $a0, $fp, -24
        beqz $a0, L35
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
L35:
L29:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L28
L30:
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
        la.pcrel $a0, s_5
        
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
L37:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L39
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
L38:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L37
L39:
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
L40:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L42
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -16
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
L41:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L40
L42:
        la.pcrel $a0, s_6
        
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
        beqz $a0, L43
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L43:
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
        la.pcrel $a0, s_7
        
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
        la.pcrel $a0, s_8
        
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
        beqz $a0, L45
        la.pcrel $a0, s_9
        
        st.d $a0, $fp, 16
L45:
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
        beqz $a0, L47
        addi.d $a0, $zero, 31
        st.d $a0, $fp, -8
L47:
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -40
L49:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -40
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L51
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
L50:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L49
L51:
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
L52:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -48
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L54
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
L55:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -56
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L57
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
        beqz $a0, L58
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
L58:
L56:
        ld.d $a0, $fp, -24
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -24
        b L55
L57:
L53:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -16
        b L52
L54:
        la.pcrel $a0, s_10
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, b_WORK
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_11
        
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
        la.pcrel $a0, s_12
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 64
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_putn
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_13
        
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
        la.pcrel $a0, s_14
        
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
        la.pcrel $a0, s_15
        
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
        la.pcrel $a0, s_16
        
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
        la.pcrel $a0, s_17
        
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
        la.pcrel $a0, s_18
        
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
        la.pcrel $a0, s_19
        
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
        la.pcrel $a0, s_3
        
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
L60:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L62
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
        la.pcrel $a0, s_20
        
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
L61:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L60
L62:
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
        la.pcrel $a0, s_21
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        addi.d $a0, $zero, 0
        st.d $a0, $fp, -8
        la.pcrel $t0, g_COUNT
        
        ld.d $a0, $t0, 0
        st.d $a0, $fp, -24
L63:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        ld.d $a0, $fp, -24
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L65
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
        beqz $a0, L68
        ld.d $a0, $fp, -16
        ld.d $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_22
        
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
L68:
        beqz $a0, L66
        la.pcrel $a0, s_20
        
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
        la.pcrel $a0, s_23
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_run
        addi.d $sp, $sp, 16
L66:
L64:
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L63
L65:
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
L69:
        bl f___getc
        st.d $a0, $fp, -16
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        beqz $a0, L71
        b L69
L71:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 13
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L73
        b L70
L73:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 8
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        bnez $a0, L77
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 127
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
L77:
        beqz $a0, L75
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a0, $a1
        beqz $a0, L78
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
L78:
        b L69
L75:
        ld.d $a0, $fp, -16
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
        xori $a0, $a0, 1
        beqz $a0, L82
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 78
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        slt $a0, $a1, $a0
L82:
        beqz $a0, L80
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
L80:
        b L69
L70:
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
L83:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L85
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L85:
        beqz $a0, L84
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L83
L84:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L86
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
L88:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L89
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L88
L89:
L86:
        la.pcrel $a0, b_LINE
        
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L90
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L90:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_24
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L92
        la.pcrel $a0, s_25
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_26
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_27
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_28
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_29
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_30
        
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
L92:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_31
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L94
        bl f_listing
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L94:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_32
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L96
        bl f_selftest
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L96:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_33
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L98
        addi.d $a0, $zero, 0
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L98:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_34
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        bnez $a0, L102
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_35
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
L102:
        beqz $a0, L100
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
        beqz $a0, L103
        la.pcrel $a0, s_36
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L104
L103:
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_35
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L105
        la.pcrel $a0, s_37
        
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
        la.pcrel $a0, s_38
        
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
        la.pcrel $a0, s_39
        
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
        b L106
L105:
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
        beqz $a0, L107
        la.pcrel $a0, s_40
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        b L108
L107:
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
L108:
L106:
L104:
        addi.d $a0, $zero, 1
        move $sp, $fp
        ld.d $fp, $sp, 0
        ld.d $t0, $sp, 8
        move $ra, $t0
        addi.d $sp, $sp, 16
        jr $ra
L100:
        la.pcrel $a0, b_LINE
        
        st.d $a0, $fp, -16
        la.pcrel $a0, b_LINE
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_41
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_same
        addi.d $sp, $sp, 16
        beqz $a0, L109
        ld.d $a0, $fp, -8
        st.d $a0, $fp, -16
L111:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
        beqz $a0, L113
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltu $a0, $zero, $a0
L113:
        beqz $a0, L112
        ld.d $a0, $fp, -8
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 1
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        add.d $a0, $a1, $a0
        st.d $a0, $fp, -8
        b L111
L112:
        ld.d $a0, $fp, -8
        ld.bu $a0, $a0, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 32
        ld.d $a1, $sp, 0
        addi.d $sp, $sp, 8
        xor $a0, $a1, $a0
        sltui $a0, $a0, 1
        beqz $a0, L114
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
L114:
L109:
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
        beqz $a0, L116
        la.pcrel $a0, s_42
        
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
L116:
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
        la.pcrel $a0, s_43
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_44
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_45
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_46
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_47
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_44
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_48
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_49
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        addi.d $a0, $zero, 0
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_put
        addi.d $sp, $sp, 40
        la.pcrel $a0, s_50
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_52
        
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
        la.pcrel $a0, s_53
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_54
        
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
        la.pcrel $a0, s_55
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_56
        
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
        la.pcrel $a0, s_57
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_58
        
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
        la.pcrel $a0, s_59
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_60
        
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
        la.pcrel $a0, s_61
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_62
        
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
        la.pcrel $a0, s_63
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_64
        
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
        la.pcrel $a0, s_22
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_51
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        la.pcrel $a0, s_65
        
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
        la.pcrel $a0, s_66
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_puts
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_0
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        la.pcrel $a0, s_67
        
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
        la.pcrel $a0, s_68
        
        addi.d $sp, $sp, -8
        st.d $a0, $sp, 0
        bl f_say
        addi.d $sp, $sp, 8
        bl f_selftest
L118:
        la.pcrel $a0, s_69
        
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
        beqz $a0, L120
        b L119
L120:
        b L118
L119:
        la.pcrel $a0, s_70
        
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
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
